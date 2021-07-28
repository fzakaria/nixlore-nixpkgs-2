From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemon-graph: init at 1.3.1
Date: Wed, 28 Jul 2021 14:19:56 +0000
Message-ID: <131736.rc678347985@nixpkgs.nixlore.dev>
In-Reply-To: <131736.rc678222884@nixpkgs.nixlore.dev>
References: <131736@nixpkgs.nixlore.dev> <131736.rc678222884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131736#discussion_r678347985
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lemon-graph/default.nix b/pkgs/development/libraries/lemon-graph/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = "https://lemon.cs.elte.hu/trac/lemon";
> +    description = "efficient library for combinatorial optimization tasks on graphs and networks";
> +    license = licenses.boost;
> +    maintainers = with maintainers; [ trepetti ];
> +    platforms = platforms.all;

Also disabled Darwin by default since a test is failing there too. The library is still inherently cross platform, and there may be a fix upstream eventually.
