From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zf: init at 0.8.0
Date: Mon, 27 Mar 2023 09:57:55 +0000
Message-ID: <222580.rc1149077309@nixpkgs.nixlore.dev>
In-Reply-To: <222580.rc1148169904@nixpkgs.nixlore.dev>
References: <222580@nixpkgs.nixlore.dev> <222580.rc1148169904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222580#discussion_r1149077309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zf/default.nix b/pkgs/tools/misc/zf/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  passthru.tests.version = testers.testVersion {package = zf;};
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/natecraddock/zf";
> +    description = "A commandline fuzzy finder that prioritizes matches on filenames";
> +    license = licenses.mit;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ dit7ya mmlb ];

The problem with with is not when it is used in meta, the problem is if you use 4 withs at the top of a 500 line file.
