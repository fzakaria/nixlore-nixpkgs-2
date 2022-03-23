From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Wed, 23 Mar 2022 20:30:18 +0000
Message-ID: <164646.rc833695526@nixpkgs.nixlore.dev>
In-Reply-To: <164646.rc832267714@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.rc832267714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r833695526
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -164,6 +166,20 @@ buildStdenv.mkDerivation ({
>  
>    inherit src unpackPhase meta;
>  
> +  # add profiling and a second configure phase if we build with pgo

As it is we're not reproducible anyway. Not sure if this is only due to the debug output.

> error: derivation '/nix/store/a8h51kq58v2qn7jaki9iw28b05xk5x97-firefox-unwrapped-98.0.2.drv' may not be deterministic: output '/nix/store/5pyd9j5ag49cayg9rgdicmm1sgsknzxd-firefox-unwrapped-98.0.2-debug' differs
