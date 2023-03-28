From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_sunlight: init at 6.1.21
Date: Tue, 28 Mar 2023 14:39:09 +0000
Message-ID: <221129.rc1150730175@nixpkgs.nixlore.dev>
In-Reply-To: <221129.rc1150681906@nixpkgs.nixlore.dev>
References: <221129@nixpkgs.nixlore.dev> <221129.rc1150681906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221129#discussion_r1150730175
X-GitHub-Login: Atemu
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

That should be its own PR probably; small and simple. Target it at staging as it's just a warning fix and we don't need that to cause rebuilds.
