From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Sat, 04 Jan 2025 16:29:06 +0000
Message-ID: <242084.rc1903122301@nixpkgs.nixlore.dev>
In-Reply-To: <242084.rc1900915594@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.rc1900915594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1903122301
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -252,9 +252,59 @@ in
> [...]
> +
> +      options = lib.mkOption {
> +         type = lib.types.attrs;
> +         default = {
> +          "no-progress-bar" = true;
> +          "--no-color" = true;
> +          "--compare-checksums" = true;
> +          "--delete" = true;

Ah, it indeed breaks when the user defines an option attr with a lower prio than `mkOptionDefault`:
```nix
exporter.options = {
  # mkOptionDefault has prio 1500
  no-color = lib.mkOverride 1600 false;
}
```

This definition then incorrectly overrides the default attr value of the module.
Although this is only of theorectical concern (there's no use in setting priorities lower than `mkOptionDefault`), it makes sense to err on the side of correctness.
