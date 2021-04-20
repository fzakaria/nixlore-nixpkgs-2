From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configuration template: add hint to install editor
Date: Tue, 20 Apr 2021 20:50:38 +0000
Message-ID: <105771.rc617023121@nixpkgs.nixlore.dev>
In-Reply-To: <105771.rc617005818@nixpkgs.nixlore.dev>
References: <105771@nixpkgs.nixlore.dev> <105771.rc617005818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105771#discussion_r617023121
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -170,7 +170,8 @@ in
>          # List packages installed in system profile. To search, run:
>          # \$ nix search wget
>          # environment.systemPackages = with pkgs; [
> -        #   wget vim
> +        #   nano vim # don't forget to add an editor to edit configuration.nix!

> Note that nano is always installed.

> Where is this set in nixos? I could not find it.

I'm not entirely sure, but I think that was here:
https://github.com/NixOS/nixpkgs/blob/e8c4b71d31ef12f2b593ff59d01b222c307e12bc/nixos/modules/config/system-path.nix#L10-L32

However, `nano` has since (in #97565) been moved to `defaultPackages` that users _can_ remove if they so choose.
