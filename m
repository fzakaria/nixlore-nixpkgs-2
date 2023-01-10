From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jfrog-cli: init at 2.32.0
Date: Tue, 10 Jan 2023 21:30:06 +0000
Message-ID: <210081.rc1066365600@nixpkgs.nixlore.dev>
In-Reply-To: <210081.patch.f2af8bd53270@nixpkgs.nixlore.dev>
References: <210081@nixpkgs.nixlore.dev> <210081.patch.f2af8bd53270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210081#discussion_r1066365600
X-GitHub-Login: bachp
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

@Detegr What is the reason to make the binary static? I don't see a benefit in doing this in nixpkgs.
