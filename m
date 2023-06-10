From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lm4tools: init at 0.1.3
Date: Sat, 10 Jun 2023 13:17:22 +0000
Message-ID: <175052.rc1225357864@nixpkgs.nixlore.dev>
In-Reply-To: <175052.patch.fe9e25a11aa7@nixpkgs.nixlore.dev>
References: <175052@nixpkgs.nixlore.dev> <175052.patch.fe9e25a11aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175052#discussion_r1225357864
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/lm4tools/default.nix b/pkgs/development/embedded/lm4tools/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +      Tools to enable multi-platform development on the TI Stellaris
> +      Launchpad boards (lm4f) and TI Tiva C boards (tm4c).
> +
> +      Includes `lm4flash` and `lmicdiusb`.
> +    '';
> +    homepage     = "https://github.com/utzig/lm4tools";
> +    downloadPage = "${homepage}/releases/tag/v${finalAttrs.version}";
> +    changelog    = downloadPage;

Nit: How about removing `rec`, and using:

```nix
  inherit (src.meta) homepage;
  downloadPage = "${src.meta.homepage}/releases/tag/v${finalAttrs.version}";
```
