From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nzyme: init at 1.1.1
Date: Tue, 19 Oct 2021 13:16:37 +0000
Message-ID: <141480.rc731854832@nixpkgs.nixlore.dev>
In-Reply-To: <141480.rc731846422@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev> <141480.rc731846422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480#discussion_r731854832
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/nzyme/builder.sh b/pkgs/servers/web-apps/nzyme/builder.sh
> @@ -0,0 +1,13 @@
> [...]
> +cp $jar $out/share/java/nzyme.jar
> +
> +mkdir -p $out/bin
> +cat > $out/bin/nzyme <<EOF
> +#! $SHELL -e
> +exec $jre/bin/java -jar $out/share/java/nzyme.jar --config-file \$1
> +EOF
> +chmod +x $out/bin/nzyme

```nix
buildPhase = ''
  jar=$src

  mkdir -p $out/share/java
  cp $jar $out/share/java/nzyme.jar

  mkdir -p $out/bin
  cat > $out/bin/nzyme <<EOF
#! $SHELL -e
exec $jre/bin/java -jar $out/share/java/nzyme.jar --config-file \$1
EOF
  chmod +x $out/bin/nzyme
''
```
should prob do it
