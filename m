From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Fri, 20 Aug 2021 00:30:07 +0000
Message-ID: <131618.rc692576175@nixpkgs.nixlore.dev>
In-Reply-To: <131618.rc692554726@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev> <131618.rc692554726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#discussion_r692576175
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -3,6 +3,14 @@
> [...]
>  }:
> +let
> +  # Since tpm2-tss is a build input to our (full) systemd build
> +  # we can't have packages the closure of tpm2-tss that depend on systemd itself.
> +  # Since procps is only used during tests (which are executed within the Nix sandbox)
> +  # we can safely pass a version that doesn't support systemd specific information.
> +  procpsWithoutSystemd = procps.override { withSystemd = false; };
> +  procps_pkg = if stdenv.isLinux then procpsWithoutSystemd else procps;

Ah, this makes sense indeed. I didn't consider that procps would be a different derivation on !linux, but in hindsight it's pretty obvious. Suggested reworded comment block:

```
# Avoid a circular dependency on Linux systems (systemd depends on tpm2-tss,
# tpm2-tss tests depend on procps, procps depends on systemd by default). This
# needs to be conditional based on isLinux because procps for other systems
# might not support the withSystemd option.
```
