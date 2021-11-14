From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiocron: init at 1.7
Date: Sun, 14 Nov 2021 20:03:47 +0000
Message-ID: <145003.rc748901499@nixpkgs.nixlore.dev>
In-Reply-To: <145003.rc747700417@nixpkgs.nixlore.dev>
References: <145003@nixpkgs.nixlore.dev> <145003.rc747700417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145003#discussion_r748901499
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiocron/default.nix b/pkgs/development/python-modules/aiocron/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [ "aiocron" ];
> +
> +  meta = with lib; {
> +    description = "Crontabs for asyncio";
> +    homepage = "https://github.com/gawel/aiocron/";
> +    license = licenses.mit;

I am almost sure that this will default to `lib.platforms.all` though, instead of just the platforms supported by Python itself.

Well, shouldn't be too much an issue though since Python will be a dependency too.
