From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotop: add release
Date: Sat, 06 Feb 2021 15:44:09 +0000
Message-ID: <112140.rc571450020@nixpkgs.nixlore.dev>
In-Reply-To: <112140.rc571446976@nixpkgs.nixlore.dev>
References: <112140@nixpkgs.nixlore.dev> <112140.rc571446976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112140#discussion_r571450020
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gotop/default.nix b/pkgs/tools/system/gotop/default.nix
> @@ -14,6 +14,8 @@ buildGoModule rec {
>    runVend = true;
>    vendorSha256 = "1mbjl7b49naaqkr2j658j17z9ryf5g3x6q34gvmrm7n9y082ggnz";
>  
> +  buildFlagsArray = [ "-ldflags=-s -w -X main.Version=v${version}" ];

This was requested in another PR (#111201). Turning off the debugging information and the stripping saves almost 10 % of the binary size in this case. Sure, `gdb` and other approaches to solve issues will no longer work.
