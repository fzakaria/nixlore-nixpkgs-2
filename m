From: "servalcatty" <servalcatty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] v2ray: 4.26.0 -> 4.27.5 and add tests
Date: Mon, 07 Sep 2020 19:32:49 +0000
Message-ID: <96958.rc484551971@nixpkgs.nixlore.dev>
In-Reply-To: <96958.rc483936666@nixpkgs.nixlore.dev>
References: <96958@nixpkgs.nixlore.dev> <96958.rc483936666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96958#discussion_r484551971
X-GitHub-Login: servalcatty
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

I'm not expecting any alternative version by calling the same `generic.nix`. I just want to separate version-related content from build instruction at the beginning, but it seems to make things complicated.
So I think I should simply merge them to keep it easy.
