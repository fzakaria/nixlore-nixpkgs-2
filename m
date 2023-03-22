From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use more lib.optionalString
Date: Wed, 22 Mar 2023 08:30:41 +0000
Message-ID: <222080.rc1144392038@nixpkgs.nixlore.dev>
In-Reply-To: <222080@nixpkgs.nixlore.dev>
References: <222080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222080#discussion_r1144392038
X-GitHub-Login: rhendric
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

Should this be `optionals` instead? `optionalString` works because dynamically-typed language, but... I don't know, is it worth pretending `optionalString` only wants strings?
