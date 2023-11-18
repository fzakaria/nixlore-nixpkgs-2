From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Sat, 18 Nov 2023 18:05:41 +0000
Message-ID: <257525.rc1398248749@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1398248749
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/clevis.md b/nixos/modules/system/boot/clevis.md
> @@ -0,0 +1,49 @@
> [...]
> +
> +Secrets are binded against the presence of a Tang server, for example:
> +```
> +echo hi | clevis encrypt tang '{"url": "http://tang.local"}' > hi.jwe
> +```
> +
> +3) Shamir Secret Sharing
> +Secrets are binded against a combination of the two precedent policies, for example:

Typo: binded => bound, precedent => preceding

Suggest:
> Using Shamir's Secret Sharing (sss), secrets are pinned using both a TPM and a tang server. For example:
