From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] v2ray: 4.26.0 -> 4.27.5 and add tests
Date: Sat, 05 Sep 2020 10:23:48 +0000
Message-ID: <96958.rc483936666@nixpkgs.nixlore.dev>
In-Reply-To: <96958.patch.32940aeec4c1@nixpkgs.nixlore.dev>
References: <96958@nixpkgs.nixlore.dev> <96958.patch.32940aeec4c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96958#discussion_r483936666
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/v2ray/generic.nix b/pkgs/tools/networking/v2ray/generic.nix
> @@ -44,6 +44,10 @@ in runCommand "v2ray-${version}" {
>      maintainers = with lib.maintainers; [ servalcatty ];
>    };
>  
> +  passthru.tests = {
> +    simple-vmess-proxy-test = nixosTests.v2ray;
> +  };

Hmm... nitpicky, but seeing as you've put this in `generic.nix`, it opens the possibility that this may get called to test an _alternate_ version of `v2ray` that also uses `generic.nix` as its base, yet, as far as I can see `nixosTests.v2ray` will always just test whatever the global default `pkgs.v2ray` is.
