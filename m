From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Mon, 08 May 2023 18:46:53 +0000
Message-ID: <215158.rc1187775626@nixpkgs.nixlore.dev>
In-Reply-To: <215158.patch.6d55fa38c981@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.patch.6d55fa38c981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1187775626
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix b/pkgs/development/compilers/opensmalltalk-vm/build-vm.nix
> @@ -0,0 +1,126 @@
> [...]
> +    let
> +      platform =
> +        if platformDir == "linux64ARMv8" then "aarch64-linux"
> +        else if platformDir == "linux64x64" then "x86_64-linux"
> +        else throw "unexpected platformDir in meta.platform";
> +    in
> +    {
> +      description = "The cross-platform virtual machine for Squeak, Pharo, Cuis, and Newspeak.";

It would be ideal to set `mainProgram` here so that something like `nix run nixpkgs#opensmalltalk-vm-squeak` would just work.
