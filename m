From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ns-3: Fix hash for 3.33
Date: Sun, 17 Jan 2021 09:16:34 +0000
Message-ID: <109547.rc559104791@nixpkgs.nixlore.dev>
In-Reply-To: <109547.rc559099976@nixpkgs.nixlore.dev>
References: <109547@nixpkgs.nixlore.dev> <109547.rc559099976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109547#discussion_r559104791
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/networking/ns-3/default.nix b/pkgs/development/libraries/science/networking/ns-3/default.nix
> @@ -97,6 +97,10 @@ stdenv.mkDerivation rec {
>      ${pythonEnv.interpreter} ./test.py --nowaf
>    '';
>  
> +  patches = [
> +    ./upstream-issue-336.patch # See https://gitlab.com/nsnam/ns-3-dev/-/issues/336

Yeah, there was two way of solving this issue in the thread, I'll rewrite the change.
