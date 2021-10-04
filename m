From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk17: init at 17.0.1+12
Date: Mon, 04 Oct 2021 09:26:31 +0000
Message-ID: <140257.rc721191001@nixpkgs.nixlore.dev>
In-Reply-To: <140257.patch.64a379be05a8@nixpkgs.nixlore.dev>
References: <140257@nixpkgs.nixlore.dev> <140257.patch.64a379be05a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140257#discussion_r721191001
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11722,27 +11727,28 @@ with pkgs;
> [...]
> -  jdk16_headless = openjdk16_headless;
> +  jdk17 = openjdk17;
> +  jdk17_headless = openjdk17_headless;
>  
>    /* default JDK */
>  
> -  jdk = jdk16;
> +  jdk-lts = jdk17;

I don't think introducing `jdk-lts` attribute is a good idea. If an application doesn't use internal APIs and doesn't parse its own bytecode then using `jdk` will work fine. If that's not the case then updating to newest JDK is going to break stuff. If a user wants an LTS, I think having to specify a version makes sense.
