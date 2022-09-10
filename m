From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kthxbye: init at 0.15
Date: Sat, 10 Sep 2022 07:32:20 +0000
Message-ID: <190496.rc967614046@nixpkgs.nixlore.dev>
In-Reply-To: <190496.rc967528694@nixpkgs.nixlore.dev>
References: <190496@nixpkgs.nixlore.dev> <190496.rc967528694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190496#discussion_r967614046
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/kthxbye.nix b/pkgs/servers/monitoring/prometheus/kthxbye.nix
> @@ -0,0 +1,53 @@
> [...]
> +    go_1_19
> +    glibc
> +    coreutils
> +  ];
> +
> +  buildPhase = ''
> +    make
> +  '';

Build fails if I use the default builder, I think, because they're building different go modules in different directories, and are running custom build params. 

Makefile for reference: https://github.com/prymitive/kthxbye/blob/main/Makefile
