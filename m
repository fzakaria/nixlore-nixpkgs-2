From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hilbish: 0.5.1 -> 0.6.0
Date: Mon, 18 Oct 2021 02:47:40 +0000
Message-ID: <142044.rc730535132@nixpkgs.nixlore.dev>
In-Reply-To: <142044.rc730512545@nixpkgs.nixlore.dev>
References: <142044@nixpkgs.nixlore.dev> <142044.rc730512545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142044#discussion_r730535132
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/hilbish/default.nix b/pkgs/shells/hilbish/default.nix
> @@ -2,25 +2,24 @@
> [...]
>    buildInputs = [ readline ];
>  
>    ldflags = [ "-s" "-w" ];
>  
>    postPatch = ''
> -    # in master vars.go is called vars_linux.go
> -    substituteInPlace vars.go \
> +    substituteInPlace vars_linux.go \

The hardcoding,  it'd be nice if the vars file followed libdir https://github.com/Rosettea/Hilbish/blob/212a52fd044eaad68d865d4ec8e99a84e2434a1a/Makefile#L4
