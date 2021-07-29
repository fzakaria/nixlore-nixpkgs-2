From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rott: init at 1.1.2
Date: Thu, 29 Jul 2021 13:02:03 +0000
Message-ID: <131864.rc679128953@nixpkgs.nixlore.dev>
In-Reply-To: <131864.rc678923204@nixpkgs.nixlore.dev>
References: <131864@nixpkgs.nixlore.dev> <131864.rc678923204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131864#discussion_r679128953
X-GitHub-Login: edolstra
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

*Having* a `.override` attribute causes memory leaks (since it prevents the inputs to a function from being garbage-collected). But given that we have it, we may as well use it...
