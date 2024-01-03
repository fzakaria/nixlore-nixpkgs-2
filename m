From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ocis
Date: Wed, 03 Jan 2024 01:17:04 +0000
Message-ID: <230190.c1874745752@nixpkgs.nixlore.dev>
In-Reply-To: <230190@nixpkgs.nixlore.dev>
References: <230190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230190#issuecomment-1874745752
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that ownCloud provide prebuilt binaries for oCIS. It's fairly simple to get these working on NixOS:

```nix
stdenv.mkDerivation {
  pname = "ocis";
  version = "5.0.0-rc.1";

  src = fetchurl {
    url = "https://github.com/owncloud/ocis/releases/download/v5.0.0-rc.1/ocis-5.0.0-rc.1-linux-amd64";
    sha256 = "8dcf8544b050638483812a0937498156300a1e711f2cdf23bf779a6f855b7d94";
  };
  dontUnpack = true;

  nativeBuildInputs = [ autoPatchelfHook ];

  installPhase = ''
    runHook preInstall
    install -D $src $out/bin/ocis
    runHook postInstall
  '';
}
```

Perhaps this can be used as a temporary solution until we can build it ourselves?
