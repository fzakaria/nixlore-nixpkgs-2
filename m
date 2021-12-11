From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socat: fix darwin build by adding missing feature check
Date: Sat, 11 Dec 2021 17:22:42 +0000
Message-ID: <150108.rc767175080@nixpkgs.nixlore.dev>
In-Reply-To: <150108.rc767163755@nixpkgs.nixlore.dev>
References: <150108@nixpkgs.nixlore.dev> <150108.rc767163755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150108#discussion_r767175080
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/socat/default.nix b/pkgs/tools/networking/socat/default.nix
> @@ -16,6 +16,13 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-ZpCp+ZkEV7UFCXonK78sv0zDVXYXb3ZkbjUksOkcF2M=";
>    };
>  
> +  patches = [
> +    # This adds missing feature checks for TCP_INFO, a Linux feature
> +    #
> +    # Discussed in https://github.com/Homebrew/homebrew-core/pull/88595
> +    ./socat-fix-feature-check-tcpinfo.patch

Before introducing the patch, the `TCP_INFO` would've had to be defined in order to properly compile. So since the Linux build did compile without the patch, there shouldn't be any loss of functionality with it.
