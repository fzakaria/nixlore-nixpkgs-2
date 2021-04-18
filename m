From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginxQuic package and boringssl update
Date: Sun, 18 Apr 2021 17:18:16 +0000
Message-ID: <119813.rc615428178@nixpkgs.nixlore.dev>
In-Reply-To: <119813.rc615426926@nixpkgs.nixlore.dev>
References: <119813@nixpkgs.nixlore.dev> <119813.rc615426926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119813#discussion_r615428178
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18665,6 +18665,15 @@ in
>  
>    nginx = nginxStable;
>  
> +  nginxQuic = callPackage ../servers/http/nginx/quic.nix {
> +    withPerl = false;
> +    # We don't use `with` statement here on purpose!
> +    # See https://github.com/NixOS/nixpkgs/pull/10474/files#r42369334
> +    modules = [ nginxModules.rtmp nginxModules.dav nginxModules.moreheaders ];

There's also quiche as alternative quic server, has different options and works via a patch + a seperate rust library linked into nginx.
