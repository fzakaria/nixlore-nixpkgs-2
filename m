From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Fri, 03 Jan 2025 13:16:50 +0000
Message-ID: <242084.rc1901776782@nixpkgs.nixlore.dev>
In-Reply-To: <242084.rc1900915594@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev> <242084.rc1900915594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#discussion_r1901776782
X-GitHub-Login: Atemu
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

A list would have all the same issues and be much less expressive.

My preferred pattern for cases like this has been:

```
config.services.paperless.exporter.options = options.services.paperless.exporter.options.default;
```

See also https://github.com/NixOS/nixpkgs/pull/296979 which would allow us to achieve this right from the option declaration.

Though in this case we'd likely want `lib.mapAttrs (_: lib.mkOptionDefault) options.services.paperless.exporter.options.default` to make each individual value overridable without needing to resort to `mkForce`.

The high-effort "proper" solution would be to turn this into a submodule that has options with default values for each script flag.

As I said though, it's questionable whether it's worth the effort.
