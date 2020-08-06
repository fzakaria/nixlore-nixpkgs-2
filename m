From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antimicro 2.3 -> antimicroX 3.0
Date: Thu, 06 Aug 2020 15:01:53 +0000
Message-ID: <91776.rc466477828@nixpkgs.nixlore.dev>
In-Reply-To: <91776.patch.1e6f11a2d0ec@nixpkgs.nixlore.dev>
References: <91776@nixpkgs.nixlore.dev> <91776.patch.1e6f11a2d0ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91776#discussion_r466477828
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/antimicroX/default.nix b/pkgs/tools/misc/antimicroX/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    xorg.libXi
> +  ];
> +
> +  meta = with lib; {
> +    description = "GUI for mapping keyboard and mouse controls to a gamepad";
> +    inherit (src.meta) homepage;
> +    maintainers = with maintainers; [ jb55 ];
> +    license = licenses.gpl3;

`gpl3` is deprecated, this should be `gpl3Only` or `gpl3Plus`. The source code has the *later* wording in the headers, so:

```suggestion
    license = licenses.gpl3Plus;
```
