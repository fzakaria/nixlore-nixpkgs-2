From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sun, 11 Jan 2026 19:03:13 +0000
Message-ID: <216245.rc2680086428@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.c29b9ef82a8d@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.c29b9ef82a8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2680086428
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/howdy/default.nix b/nixos/modules/services/security/howdy/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +          `services.linux-enable-ir-emitter` for enabling the IR emitter support.
> +
> +          ::: {.caution}
> +          Howdy is not a safe alternative to unlocking with your password. It
> +          can be fooled using a well-printed photo.
> +
> +          Do **not** use it as the sole authentication method for your system.
> +          :::

How do we reconcile this warning with the PAM rule that hardcodes `sufficient` as the control? If we want other authentication modes to remain enabled, then we should use `requisite` or `required` for Howdy.
