From: "aaschmid" <aaschmid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat-extras: fix build on Darwin
Date: Sat, 08 May 2021 19:04:58 +0000
Message-ID: <122069.rc628784957@nixpkgs.nixlore.dev>
In-Reply-To: <122069.rc628784461@nixpkgs.nixlore.dev>
References: <122069@nixpkgs.nixlore.dev> <122069.rc628784461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122069#discussion_r628784957
X-GitHub-Login: aaschmid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat-extras/default.nix b/pkgs/tools/misc/bat-extras/default.nix
> @@ -48,6 +49,7 @@ let
>  
>      # Run the library tests as they don't have external dependencies
>      doCheck = true;
> +    checkInputs = [ getconf ];

You mean that we just set it on Darwin? I though to keep it always as it is definitively required on both, however somehow included in linux `stdenv` or somewhat else ...
