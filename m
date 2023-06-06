From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.builder: provide NixOS module options for macos-builder.nix
Date: Tue, 06 Jun 2023 17:24:23 +0000
Message-ID: <224479.rc1220047754@nixpkgs.nixlore.dev>
In-Reply-To: <224479.patch.397d405f1160@nixpkgs.nixlore.dev>
References: <224479@nixpkgs.nixlore.dev> <224479.patch.397d405f1160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224479#discussion_r1220047754
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -24,156 +24,171 @@ in
> [...]
> -  #
> -  # This works around that by using a public DNS server other than the DNS
> -  # server that QEMU provides (normally 10.0.2.3)
> -  networking.nameservers = [ "8.8.8.8" ];
> -
> -  nix.settings = {
> -    auto-optimise-store = true;
> +  config = mkIf cfg.enable {

This does not enable a system service or something resembling that. So if we need a flag for this at all, it should not be `services.macos-builder.enable`.

Instead, this module is a profile, which is just a set of unconditional definitions.

Why did you make the configuration conditional?
