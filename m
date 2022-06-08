From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: add passthru.tests
Date: Wed, 08 Jun 2022 09:52:34 +0000
Message-ID: <176808.rc892158722@nixpkgs.nixlore.dev>
In-Reply-To: <176808.patch.de05adebbc03@nixpkgs.nixlore.dev>
References: <176808@nixpkgs.nixlore.dev> <176808.patch.de05adebbc03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176808#discussion_r892158722
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -196,7 +196,10 @@ rec {
>      sha256 = "sha256-LkRCumyNHVBSsXRp1ovNMGCeidK/jVCjh9H1HSE1Lm8=";
>      vendorSha256 = "sha256-CVgAmPM0nt0Wx+N0qs+IO5KwCWnbfif70EHjBi0bIsQ=";
>      patches = [ ./provider-path-0_15.patch ];
> -    passthru = { inherit plugins; };
> +    passthru = {
> +      inherit plugins;
> +      tests = { inherit terraform_plugins_test; };
> +     };

```suggestion
    };
```
