From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xserver exclude packages
Date: Mon, 11 Apr 2022 12:56:44 +0000
Message-ID: <168194.rc847296855@nixpkgs.nixlore.dev>
In-Reply-To: <168194.patch.28539842d8c2@nixpkgs.nixlore.dev>
References: <168194@nixpkgs.nixlore.dev> <168194.patch.28539842d8c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168194#discussion_r847296855
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -181,6 +181,13 @@ in
>          '';
>        };
>  
> +      excludePackages = mkOption {

I am not convinced moving it to X11 makes sense. Especially since the meaning of “X11 package” is ambiguous – either it is packages from Xorg project (in which case I would not expect it to include e.g. GNOME packages), or it means any graphical package (and then the name does not really make sense, since most GUI apps are based on a toolkit that abstracts the display server, making them no less Wayland than X). And also the latter would imply that the option works for every module under `services.xserver`, which is decidedly not the case – it is only implemented by Xserver and few DEs that tend to install lot of stuff by default.
