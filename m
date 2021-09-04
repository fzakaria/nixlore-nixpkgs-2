From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shen-sbcl: rewrite
Date: Sat, 04 Sep 2021 19:42:03 +0000
Message-ID: <136660.rc702321065@nixpkgs.nixlore.dev>
In-Reply-To: <136660.patch.4f7808842d19@nixpkgs.nixlore.dev>
References: <136660@nixpkgs.nixlore.dev> <136660.patch.4f7808842d19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136660#discussion_r702321065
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

Isn't `checkTarget = "test-sbcl";` necessary here?
