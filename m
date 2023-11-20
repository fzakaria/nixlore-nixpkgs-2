From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 20 Nov 2023 14:37:13 +0000
Message-ID: <257525.rc1399295735@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1399295735
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/clevis.md b/nixos/modules/system/boot/clevis.md
> @@ -0,0 +1,51 @@
> [...]
> +[Clevis](https://github.com/latchset/clevis)
> +is a framework for automated decryption of resources.
> +Clevis allows for secure unattended disk decryption during boot, using decryption policies that must be satisfied for the data to decrypt.
> +
> +
> +## Create a secret {#module-boot-clevis-create-secret}
> +
> +Secrets have to be created through the clevis command line. 3 types of policies are supported:

One of the things I'm most worried about in these schemes is whether is the actual keymatter / plaintext secret ever ends up in the Nix store.

I think this paragraph is the right place to talk about that. (And what a JWE is, assuming it's a file in  "[JSON Web Encryption](https://datatracker.ietf.org/doc/html/rfc7516) format.) 

The verbiage that [agenix](https://github.com/ryantm/agenix/blob/main/README.md) uses is this:

> An `agenix` command line app (CLI) to encrypt secrets into secured `.age` files that can be copied into the Nix store.

I like that distinction. The user has a secret. There's a tool that encrypts it, so that it can be shared safely (possibly on the public internet!). If the user has a resource (like a TPM with some unnamed content in it or a Tang server or both) then the secret is able to be automatically decrypted. Otherwise it is not.
