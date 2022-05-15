From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/_1password{,-gui}: use a static gid
Date: Sun, 15 May 2022 08:42:43 +0000
Message-ID: <172058.rc873133087@nixpkgs.nixlore.dev>
In-Reply-To: <172058.patch.2a58907251af@nixpkgs.nixlore.dev>
References: <172058@nixpkgs.nixlore.dev> <172058.patch.2a58907251af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172058#discussion_r873133087
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/_1password-gui.nix b/nixos/modules/programs/_1password-gui.nix
> @@ -8,19 +8,16 @@ let
>  
>  in
>  {
> +  imports = [
> +    (mkRemovedOptionModule [ "programs" "_1password-gui" "gid" ] ''
> +      A preallocated GID would be used instead.

Why "would" and not "will"? Is this hypothetical or conditional in any way?
