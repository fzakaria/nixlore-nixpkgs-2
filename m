From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Sun, 19 Oct 2025 15:08:01 +0000
Message-ID: <158513.rc2443355570@nixpkgs.nixlore.dev>
In-Reply-To: <158513.patch.d1a069c8d3bd@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.patch.d1a069c8d3bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r2443355570
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pwquality/default.nix b/nixos/modules/security/pwquality/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  options = {
> +    security.pwquality = {
> +      package = lib.mkPackageOption pkgs "libpwquality" { };
> +
> +      pam = {
> +        # enabled and enforced between pam.nix
> +        # setting adopted by definition in pamOpts for `security.pam.services.<name>.pwquality`
> +        enable = lib.mkEnableOption "PAM pwquality system globally to enforce complex passwords";

Is there any sense in which `pwquality` can be enabled _without_ PAM? I see that the global settings file can be written, but will that ever do anything useful without the PAM module?

I'm asking because the option pattern here is atypical for PAM services. The pattern here seems to be:

- `security.pwquality`: general (non-PAM?) pwquality settings
- `security.pwquality.pam`: global PAM settings
- `security.pam.services.<name>.pwquality`: service-specific PAM settings

For better or for worse, the established pattern is more like this:

- `security.pwquality`: general (non-PAM?) pwquality settings
- **`security.pam.pwquality`: global PAM settings**
- `security.pam.services.<name>.pwquality`: service-specific PAM settings

`pam.nix` is obviously bloated, so it's nice that the options here are defined in another file. But at some point, the global settings need to be refactored under `security.pam`, so it will be nice for the options pattern to stay consistent in the meantime. If that doesn't make sense for `pwquality`, let me know.
