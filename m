From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zlint: init at 3.4.0
Date: Wed, 23 Nov 2022 20:58:48 +0000
Message-ID: <201537.rc1030865476@nixpkgs.nixlore.dev>
In-Reply-To: <201537.rc1030840191@nixpkgs.nixlore.dev>
References: <201537@nixpkgs.nixlore.dev> <201537.rc1030840191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201537#discussion_r1030865476
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/zlint/default.nix b/pkgs/tools/security/zlint/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +  ];
> +
> +  # Checks rely on .git directory, leaveDotGit makes the source derivation flaky.
> +  doCheck = false;

that got dropped in 3.4.1 which just released on Sunday and that I missed.
https://github.com/NixOS/nixpkgs/pull/202590
