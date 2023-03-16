From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Thu, 16 Mar 2023 06:20:29 +0000
Message-ID: <221109.rc1138176180@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1135345983@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1135345983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1138176180
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/default.nix b/nixos/lib/default.nix
> @@ -29,10 +32,23 @@ in
> [...]
> +
> +  # experimental
> +
>    inherit (seqAttrsIf (!featureFlags?minimalModules) minimalModulesWarning eval-config-minimal)
>      evalModules
>      ;
>  
> +  inherit (seqAttrsIf (!featureFlags?standardModules) standardModulesWarning eval-config-standard)

I removed the feature flag straight away... That makes more sense when we start dogfooding it already in the tests.
