From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muon: init at unstable-2022-09-24
Date: Sun, 04 Sep 2022 14:39:14 +0000
Message-ID: <169961.rc962325112@nixpkgs.nixlore.dev>
In-Reply-To: <169961.patch.954d07720abc@nixpkgs.nixlore.dev>
References: <169961@nixpkgs.nixlore.dev> <169961.patch.954d07720abc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169961#discussion_r962325112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/muon/default.nix b/pkgs/development/tools/build-managers/muon/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +}:
> +
> +let
> +  # Courtesy of sternenseemann and FRidh
> +  featureFlag = feature: flag:
> +    "-D${feature}=${if flag then "enabled" else "disabled"}";
> +  conditionFlag = condition: flag:
> +    "-D${condition}=${if flag then "true" else "false"}";

```suggestion
    "-D${condition}=${lib.boolToString flag}";
```
