From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware/cpu/x86/msr: init
Date: Thu, 05 Oct 2023 13:38:51 +0000
Message-ID: <258994.rc1347439086@nixpkgs.nixlore.dev>
In-Reply-To: <258994.rc1347425993@nixpkgs.nixlore.dev>
References: <258994@nixpkgs.nixlore.dev> <258994.rc1347425993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258994#discussion_r1347439086
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/intel-msr.nix b/nixos/modules/hardware/cpu/intel-msr.nix
> @@ -0,0 +1,58 @@
> [...]
> +  cfg = config.hardware.cpu.intel.msr;
> +  opt = options.hardware.cpu.intel.msr;
> +  defaultGroup = "msr";
> +  isDefaultGroup = cfg.group == defaultGroup;
> +  set = "to set for devices of the `msr` kernel subsystem.";
> +in
> +{
> +  options.hardware.cpu.intel.msr = with lib.options; {

Hmm... I only came across references to Intel CPUs, but you are right, there seem to be AMD CPUs that support it. Which name do you suggest? `hardware.cpu.x86.msr`?
