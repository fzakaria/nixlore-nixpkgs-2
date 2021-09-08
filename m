From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shen-sbcl: rewrite
Date: Wed, 08 Sep 2021 14:13:00 +0000
Message-ID: <136660.rc704460289@nixpkgs.nixlore.dev>
In-Reply-To: <136660.rc702321065@nixpkgs.nixlore.dev>
References: <136660@nixpkgs.nixlore.dev> <136660.rc702321065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136660#discussion_r704460289
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/shen-sbcl/default.nix b/pkgs/development/interpreters/shen-sbcl/default.nix
> @@ -1,30 +1,39 @@
> [...]
> -    make sbcl
>    '';
> +
> +  buildFlags = [ "build-sbcl" ];
> +
> +  checkTarget = "test-sbcl";
> +
> +  doCheck = true;

Ah yeah that was what I was meaning to point out, but I overlooked that you already had the correct `checkTarget`, nevermind.
