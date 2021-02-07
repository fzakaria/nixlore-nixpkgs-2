From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: fix internal build version
Date: Sun, 07 Feb 2021 16:25:18 +0000
Message-ID: <112104.rc571642069@nixpkgs.nixlore.dev>
In-Reply-To: <112104.rc571627614@nixpkgs.nixlore.dev>
References: <112104@nixpkgs.nixlore.dev> <112104.rc571627614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112104#discussion_r571642069
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nebula/default.nix b/pkgs/tools/networking/nebula/default.nix
> @@ -17,7 +17,7 @@ buildGoModule rec {
>  
>    subPackages = [ "cmd/nebula" "cmd/nebula-cert" ];
>  
> -  buildFlagsArray = [ "-ldflags='-X main.Build=${version}'" ];
> +  buildFlagsArray = [ "-ldflags=" "-X main.Build=${version}" ];

I would move it to bash, until we have `__structuredAttrs`. That will work in all cases so it will be much less confusing than doing `buildFlagsArray` in Nix.
