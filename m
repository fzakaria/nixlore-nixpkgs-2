From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Disk quota module
Date: Sat, 02 Apr 2022 18:54:16 +0000
Message-ID: <166575.rc841107858@nixpkgs.nixlore.dev>
In-Reply-To: <166575.patch.61d6b238df95@nixpkgs.nixlore.dev>
References: <166575@nixpkgs.nixlore.dev> <166575.patch.61d6b238df95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166575#discussion_r841107858
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/quotas.nix b/nixos/modules/tasks/filesystems/quotas.nix
> @@ -0,0 +1,115 @@
> [...]
> +        serviceConfig = {
> +          Type = "oneshot";
> +          # First turn off the quotas to safely run `quotacheck`.
> +          # See https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/6/html/storage_administration_guide/disk-quotas-keep-accurate
> +          ExecStart = "${pkgs.writeShellScript "set-disk-quotas" ''
> +            quotaoff --all --user --group --verbose
> +            quotacheck --all --user --no-remount --verbose
> +            quotaon --all --user --group --verbose

how long does this take? is it wise to do this on *every* boot and every rebuild that touches quotas?
