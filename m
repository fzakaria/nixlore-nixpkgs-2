From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kicad-testing: init at 7.0-2024-01-07
Date: Sat, 25 Nov 2023 16:13:52 +0000
Message-ID: <255271.rc1405159066@nixpkgs.nixlore.dev>
In-Reply-To: <255271.patch.e0fe5cf69ff1@nixpkgs.nixlore.dev>
References: <255271@nixpkgs.nixlore.dev> <255271.patch.e0fe5cf69ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255271#discussion_r1405159066
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -56,6 +57,8 @@
>  
>  assert lib.assertMsg (!(sanitizeAddress && sanitizeThreads))
>    "'sanitizeAddress' and 'sanitizeThreads' are mutually exclusive, use one.";
> +assert testing -> !stable
> +  -> throw "testing implies stable and cannot be used with stable = false";

@pbsds i test for testing / unstable mutual exclusivity here
fairly sure i confirmed this works as intended
