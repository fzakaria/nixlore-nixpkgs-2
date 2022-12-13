From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swraid/mdcheck: add mdcheck timer for swraid device scrub
Date: Tue, 13 Dec 2022 22:07:49 +0000
Message-ID: <204713.rc1047801577@nixpkgs.nixlore.dev>
In-Reply-To: <204713.rc1047408858@nixpkgs.nixlore.dev>
References: <204713@nixpkgs.nixlore.dev> <204713.rc1047408858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204713#discussion_r1047801577
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/mdcheck.nix b/nixos/modules/services/hardware/mdcheck.nix
> @@ -0,0 +1,62 @@
> [...]
> +in
> +{
> +  options.services.mdcheck = {
> +    enable = mkEnableOption (lib.mdDoc ''
> +      This option enables mdcheck timers that run regular full scrubs of the
> +      md devices.  These processes can also cause high I/O utilization; the
> +      configuration option `boot.kernel.sysctl."dev.raid.speed_limit_max"`
> +      can be used to limit the I/O utilization of the mdcheck processes.

@SuperSandro2000 Why? It would just be trading one oneliner for another.
