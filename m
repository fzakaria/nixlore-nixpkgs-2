From: "ionutnechita" <ionutnechita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_sunlight: init at 6.1.21
Date: Wed, 29 Mar 2023 05:30:45 +0000
Message-ID: <221129.rc1151411576@nixpkgs.nixlore.dev>
In-Reply-To: <221129.rc1150681906@nixpkgs.nixlore.dev>
References: <221129@nixpkgs.nixlore.dev> <221129.rc1150681906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221129#discussion_r1151411576
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -966,7 +966,7 @@ let
>        FSL_MC_UAPI_SUPPORT = mkIf (stdenv.hostPlatform.system == "aarch64-linux") (whenAtLeast "5.12" yes);
>  
>        ASHMEM =                 { optional = true; tristate = whenBetween "5.0" "5.18" "y";};
> -      ANDROID =                { optional = true; tristate = whenAtLeast "5.0" "y";};
> +      ANDROID =                { optional = true; tristate = whenBetween "5.0" "5.19" "y";};

I created new PR for android option:

https://github.com/NixOS/nixpkgs/pull/223694
