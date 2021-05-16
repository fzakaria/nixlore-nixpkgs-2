From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucap: broken on darwin
Date: Sun, 16 May 2021 19:10:02 +0000
Message-ID: <123160.rc633127253@nixpkgs.nixlore.dev>
In-Reply-To: <123160.rc633106205@nixpkgs.nixlore.dev>
References: <123160@nixpkgs.nixlore.dev> <123160.rc633106205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123160#discussion_r633127253
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/gnucap/default.nix b/pkgs/applications/science/electronics/gnucap/default.nix
> @@ -9,6 +9,10 @@ stdenv.mkDerivation rec {
>      sha256 = "12rlwd4mfc54qq1wrx5k8qk578xls5z4isf94ybkf2z6qxk4mhnj";
>    };
>  
> +  makeFlags = [
> +    "TARGET_EXT=${stdenv.hostPlatform.extensions.sharedLibrary}"

Oh duh. I didn't mind the empty `TARGET_EXT = ` lines in the makefiles, but of course the purpose of those is executables. Any way, I removed it and just kept the broken flag.
