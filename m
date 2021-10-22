From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hilbish: 0.5.1 -> 0.6.0
Date: Fri, 22 Oct 2021 04:34:05 +0000
Message-ID: <142044.rc734227749@nixpkgs.nixlore.dev>
In-Reply-To: <142044.rc730512545@nixpkgs.nixlore.dev>
References: <142044@nixpkgs.nixlore.dev> <142044.rc730512545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142044#discussion_r734227749
X-GitHub-Login: legendofmiracles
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

It's kinda been fixed upstream, you can specify the base directory with the -X flag to the go compiler
New update with the change: https://github.com/NixOS/nixpkgs/pull/142533
