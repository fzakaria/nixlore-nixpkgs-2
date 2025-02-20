From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_elasticsearch_7.17.10_=E2=86=92_8.9.0?=
Date: Thu, 20 Feb 2025 12:33:29 +0000
Message-ID: <245430.c2671367817@nixpkgs.nixlore.dev>
In-Reply-To: <245430@nixpkgs.nixlore.dev>
References: <245430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245430#issuecomment-2671367817
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for people OK with doing manual install (8.17.2-linux-x86_64):

```nix
  elasticsearch' = with pkgs; stdenv.mkDerivation {
    pname = "elasticsearch";
    version = "8.17.2";
    src = fetchurl {
      url = "https://artifacts.elastic.co/downloads/elasticsearch/elasticsearch-8.17.2-linux-x86_64.tar.gz";
      hash = "sha256-ayqi8UasO9p58hHSvx4T7/Ep5Q1dBJQeUTchIPoPv0c=";
    };
    patches = [ ./es-home-6.x.patch ];
    postPatch = ''
      substituteInPlace bin/elasticsearch-env --replace \
        "ES_CLASSPATH=\"\$ES_HOME/lib/*\"" \
        "ES_CLASSPATH=\"$out/lib/*\""

      substituteInPlace bin/elasticsearch-cli --replace \
        "ES_CLASSPATH=\"\$ES_CLASSPATH:\$ES_HOME/\$additional_classpath_directory/*\"" \
        "ES_CLASSPATH=\"\$ES_CLASSPATH:$out/\$additional_classpath_directory/*\""
    '';
    nativeBuildInputs = [ makeWrapper ] ++ lib.optional (!stdenv.hostPlatform.isDarwin) autoPatchelfHook;
    buildInputs = [ jre_headless util-linuxMinimal zlib ];
    runtimeDependencies = [ zlib ];
    installPhase = ''
      mkdir -p $out
      cp -R bin config lib modules plugins $out

      chmod +x $out/bin/*

      substituteInPlace $out/bin/elasticsearch \
        --replace 'bin/elasticsearch-keystore' "$out/bin/elasticsearch-keystore"

      wrapProgram $out/bin/elasticsearch \
        --prefix PATH : "${lib.makeBinPath [ util-linuxMinimal coreutils gnugrep ]}" \
        --set ES_JAVA_HOME "${jre_headless}"

      wrapProgram $out/bin/elasticsearch-plugin \
        --set ES_JAVA_HOME "${jre_headless}"
    '';
  };
```

you will need es-home-6.x.patch file from here https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/search/elasticsearch/es-home-6.x.patch
