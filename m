From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udisks2: add option mountOnMedia
Date: Fri, 10 Feb 2023 13:11:31 +0000
Message-ID: <153098.rc1102751507@nixpkgs.nixlore.dev>
In-Reply-To: <153098.patch.61219651fe0c@nixpkgs.nixlore.dev>
References: <153098@nixpkgs.nixlore.dev> <153098.patch.61219651fe0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153098#discussion_r1102751507
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udisks2.nix b/nixos/modules/services/hardware/udisks2.nix
> @@ -19,7 +18,18 @@ in
> [...]
> +      mountRoot = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = mdDoc ''
> +          By default, udisks2 mounts removable drives under the ACL controlled directory `/run/media/$USER/`.
> +          If you wish to mount under `/media` instead, enable this option. This feature will also clean `/media`
> +          directory at every boot. Since `/media`, unlike `/run`, is not mounted by default as a tmpfs, it
> +          needs to be cleaned to get rid of stale mountpoints.

```suggestion
          When enabled, instructs udisks2 to mount removable drives under `/media/` directory, instead of the default, ACL-controlled `/run/media/$USER/`.

          Since `/media/` is not mounted as tmpfs by default, it requires cleanup to get rid of stale mountpoints; enabling this option will take care of this at boot.
```

(It happens at boot, or at _re_ boot?)
