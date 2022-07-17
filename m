From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdiskmark: init at 2.3.0
Date: Sun, 17 Jul 2022 18:10:32 +0000
Message-ID: <181605.rc922877296@nixpkgs.nixlore.dev>
In-Reply-To: <181605.patch.4a5bc261380e@nixpkgs.nixlore.dev>
References: <181605@nixpkgs.nixlore.dev> <181605.patch.4a5bc261380e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181605#discussion_r922877296
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/kdiskmark/default.nix b/pkgs/tools/filesystems/kdiskmark/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      If kdiskmark is not run as root it can rely on polkit to get the necessary
> +      privileges. In this case you must install it with `environment.systemPackages`
> +      on NixOS, nix-env will not work.
> +    '';
> +    homepage = "https://github.com/JonMagon/KDiskMark";
> +    maintainers = [ maintainers.symphorien ];
> +    license = [ lib.licenses.gpl3Only ];
> +    platforms = lib.platforms.linux;

`lib` is already in scope:
```suggestion
    license = licenses.gpl3Only;
    platforms = platforms.linux;
```
