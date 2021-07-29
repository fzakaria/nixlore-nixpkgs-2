From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rott: init at 1.1.2
Date: Thu, 29 Jul 2021 16:10:02 +0000
Message-ID: <131864.rc679293487@nixpkgs.nixlore.dev>
In-Reply-To: <131864.rc678923204@nixpkgs.nixlore.dev>
References: <131864@nixpkgs.nixlore.dev> <131864.rc678923204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131864#discussion_r679293487
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29471,6 +29471,12 @@ in
>  
>    rocksndiamonds = callPackage ../games/rocksndiamonds { };
>  
> +  rott = callPackage ../games/rott { };
> +
> +  rott-shareware = callPackage ../games/rott {
> +    buildShareware = true;
> +  };

Well both approaches seems to have their pros and cons -- with an override you don't have to refer to the same file multiple times, but we introduce a memory leak, and with a function invocation we prevent a memory leak but we need to update two files.

I'll change this into an override, because I guess since this is used more often, it has become the established practice. I still prefer the other solution, but I guess we can always change this into something better when the memory leaks have been sorted out.
