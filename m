From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Mon, 07 Aug 2023 23:37:12 +0000
Message-ID: <245670.rc1286465292@nixpkgs.nixlore.dev>
In-Reply-To: <245670.rc1285533928@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.rc1285533928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1286465292
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nbqa/default.nix b/pkgs/tools/misc/nbqa/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  '';
> +
> +  preCheck = ''
> +    # Allow the tests to run `nbqa` itself from the path
> +    export PATH="$out/bin":"$PATH"
> +  '';
> +
> +  checkInputs = with python3.pkgs; [

OK, I've removed `with python3.pkgs;` since that would make `black` ambiguous to the reader and would install the wrong package.
