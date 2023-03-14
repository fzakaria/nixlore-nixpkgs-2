From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Tue, 14 Mar 2023 10:42:54 +0000
Message-ID: <221109.rc1135345983@nixpkgs.nixlore.dev>
In-Reply-To: <221109.patch.6549d8213f68@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.patch.6549d8213f68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1135345983
X-GitHub-Login: roberth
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

```suggestion
  inherit (seqAttrsIf (!featureFlags?publicEvalSystem) publicEvalSystemWarning eval-config-standard)
```

A bit more meaningful I think.
