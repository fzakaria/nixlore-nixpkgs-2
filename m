From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/java: add binfmt option
Date: Fri, 13 Jan 2023 18:54:17 +0000
Message-ID: <208414.rc1069873022@nixpkgs.nixlore.dev>
In-Reply-To: <208414.rc1069842293@nixpkgs.nixlore.dev>
References: <208414@nixpkgs.nixlore.dev> <208414.rc1069842293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208414#discussion_r1069873022
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/java.nix b/nixos/modules/programs/java.nix
> @@ -40,12 +38,38 @@ in
> [...]
> +    boot.binfmt.registrations = mkIf cfg.binfmt {
> +      java-class = {
> +        recognitionType = "extension";
> +        magicOrExtension = "class";
> +        interpreter = pkgs.writeShellScript "java-class-wrapper" ''
> +          file=''${1%%.class}
> +          file=''${file/.\//}
> +          java $file

I didn't know there's a setup-hook. I used the [Arch Linux Wiki](https://wiki.archlinux.org/title/Binfmt_misc_for_Java) to help do this.
