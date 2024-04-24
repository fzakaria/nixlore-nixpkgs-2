From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflogs: init at 8.3.42
Date: Wed, 24 Apr 2024 21:34:52 +0000
Message-ID: <248403.rc1578545682@nixpkgs.nixlore.dev>
In-Reply-To: <248403.patch.594f743d981b@nixpkgs.nixlore.dev>
References: <248403@nixpkgs.nixlore.dev> <248403.patch.594f743d981b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248403#discussion_r1578545682
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/fflogs/package.nix b/pkgs/by-name/ff/fflogs/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  extraInstallCommands = ''
> +    mkdir -p $out/share/applications
> +    cp -r ${extracted}/usr/share/icons $out/share/
> +    cp ${extracted}/fflogs.desktop $out/share/applications/
> +    sed -i s@^Exec=.\*@Exec=$out/bin/fflogs@g $out/share/applications/fflogs.desktop

please avoid nix store paths in desktop entries

```suggestion
    sed -i s@^Exec=.\*@Exec=fflogs@g $out/share/applications/fflogs.desktop
```
