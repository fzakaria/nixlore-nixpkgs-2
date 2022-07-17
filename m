From: "shikanime" <shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc: init at 2.4.1
Date: Sun, 17 Jul 2022 20:27:53 +0000
Message-ID: <173681.rc922891817@nixpkgs.nixlore.dev>
In-Reply-To: <173681.rc922832224@nixpkgs.nixlore.dev>
References: <173681@nixpkgs.nixlore.dev> <173681.rc922832224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173681#discussion_r922891817
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/crc/default.nix b/pkgs/applications/networking/cluster/crc/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "code-ready";
> +    repo = "crc";
> +    rev = "v${version}";
> +    sha256 = "4ckHvIswVwECAKsa/yN9rJSqZb04ZP1Zomq+1UdT1OY=";
> +    # makefile calculates git commit and needs the git folder for it
> +    leaveDotGit = true;
> +  };

We technical can use the `COMMIT_SHA` env var, the default behaviour of the build system is to find the git commit from the `.git`
