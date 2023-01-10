From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jfrog-cli: init at 2.32.0
Date: Tue, 10 Jan 2023 21:35:51 +0000
Message-ID: <210081.rc1066369568@nixpkgs.nixlore.dev>
In-Reply-To: <210081.rc1066365600@nixpkgs.nixlore.dev>
References: <210081@nixpkgs.nixlore.dev> <210081.rc1066365600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210081#discussion_r1066369568
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/jfrog-cli/default.nix b/pkgs/tools/misc/jfrog-cli/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgs.glibc.static ];
> +  CGO_ENABLED = 0;
> +  ldflags = [
> +    "-w"
> +    "-extldflags"
> +    "-static"
> +  ];

That's just how it is built and distributed upstream. I'm new to Nix and I didn't think it through. I'll try building a dynamic version tomorrow and will update the PR if there's no issues.
