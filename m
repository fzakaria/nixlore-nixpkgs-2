From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: add format check to `console.colors`
Date: Sun, 04 Sep 2022 18:51:02 +0000
Message-ID: <189749.rc962354485@nixpkgs.nixlore.dev>
In-Reply-To: <189749.patch.cb406199968f@nixpkgs.nixlore.dev>
References: <189749@nixpkgs.nixlore.dev> <189749.patch.cb406199968f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189749#discussion_r962354485
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -73,8 +73,8 @@ in
>      };
>  
>      colors = mkOption {
> -      type = types.listOf types.str;
> -      default = [];
> +      type = with types; listOf (strMatching "[a-zA-Z0-9]{6}");

```suggestion
      type = with types; listOf (strMatching "[[:xdigit:]]{6}");
```
This should match exactly an hex RGB colour.
