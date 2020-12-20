From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keystore-explorer: init at 5.4.4
Date: Sun, 20 Dec 2020 19:21:10 +0000
Message-ID: <96046.rc546417646@nixpkgs.nixlore.dev>
In-Reply-To: <96046.patch.ce5d0b66b3d0@nixpkgs.nixlore.dev>
References: <96046@nixpkgs.nixlore.dev> <96046.patch.ce5d0b66b3d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96046#discussion_r546417646
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keystore-explorer/default.nix b/pkgs/applications/misc/keystore-explorer/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    exec ${kseJdk}/bin/java -jar $out/share/keystore-explorer/kse.jar "\$@"
> +    EOF
> +    chmod +x $out/bin/keystore-explorer
> +
> +    runHook postInstall
> +  '';
> +
> +  dontStrip = true;

It might be proper to add:

```suggestion
  dontStrip = true;
  dontBuild = true;
  dontConfigure = true;
```
