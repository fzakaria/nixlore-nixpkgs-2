From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use more lib.optionalString
Date: Sun, 26 Mar 2023 14:57:45 +0000
Message-ID: <222080.rc1148573890@nixpkgs.nixlore.dev>
In-Reply-To: <222080.rc1144392038@nixpkgs.nixlore.dev>
References: <222080@nixpkgs.nixlore.dev> <222080.rc1144392038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222080#discussion_r1148573890
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/tts.nix b/nixos/modules/services/audio/tts.nix
> @@ -106,7 +106,7 @@ in
>              + optionalString (options.useCuda) " --use_cuda"
>              + (concatMapStringsSep " " escapeShellArgs options.extraArgs);
>            CapabilityBoundingSet = "";
> -          DeviceAllow = if options.useCuda then [
> +          DeviceAllow = optionalString options.useCuda [

This changed the hardening properties of the module. An empty string means we make sure no devices are allowed, while an empty list gets dropped from the unit entirely, thus allowing any device.

It needs to be list and fallback to (an empty) string otherwise.
