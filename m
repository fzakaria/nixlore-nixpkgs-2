From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crc: init at 2.4.1
Date: Sun, 17 Jul 2022 21:24:36 +0000
Message-ID: <173681.rc922897381@nixpkgs.nixlore.dev>
In-Reply-To: <173681.rc922832224@nixpkgs.nixlore.dev>
References: <173681@nixpkgs.nixlore.dev> <173681.rc922832224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173681#discussion_r922897381
X-GitHub-Login: SuperSandro2000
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

I would suggest to just hardcode COMMIT_SHA to version to keep the fetcher purer.
