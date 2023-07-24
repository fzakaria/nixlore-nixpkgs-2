From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Mon, 24 Jul 2023 01:47:36 +0000
Message-ID: <244907.rc1271643627@nixpkgs.nixlore.dev>
In-Reply-To: <244907@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271643627
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-loader-options.nix b/nixos/lib/make-loader-options.nix
> @@ -0,0 +1,38 @@
> [...]
> +        internal = true;
> +        description = mdDoc ''
> +         Whether the bootloader setup runs append-initrd-secrets.
> +         If not, any needed secrets must be copied into the initrd
> +         and thus added to the store.
> +
> +         This means that the "secrets" are absolutely not secrets
> +         with respect to that feature.

Hm? What do you mean here?

I think the alternative is that if it's not supported it's not supported. This sounds like it would implicitly add secrets in an insecure way.

```suggestion
         When unsupported, and initrdSecrets are configured to be used,
         the system build will error out accordingly.
```

Or am I misunderstanding?
