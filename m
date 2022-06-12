From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: use SRI hash format, reformat the package, minor buildInputs changes
Date: Sun, 12 Jun 2022 09:53:50 +0000
Message-ID: <177349.rc895145672@nixpkgs.nixlore.dev>
In-Reply-To: <177349.patch.312928f0bc5d@nixpkgs.nixlore.dev>
References: <177349@nixpkgs.nixlore.dev> <177349.patch.312928f0bc5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177349#discussion_r895145672
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -10,27 +19,27 @@
> [...]
>  
>  assert aclSupport -> acl != null;
>  assert selinuxSupport -> libselinux != null && libsepol != null;
>  
> -with lib;
> -
> +let
> +  isNotCross = (stdenv.hostPlatform == stdenv.buildPlatform);

Been meaning to ask this in the previous PR. Why have a negative bool? What about `isCross`? You mostly use it with `!` anyway
