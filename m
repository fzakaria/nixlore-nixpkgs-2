From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Wed, 23 Mar 2022 23:06:20 +0000
Message-ID: <164646.rc833790764@nixpkgs.nixlore.dev>
In-Reply-To: <164646.rc832267714@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.rc832267714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r833790764
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -164,6 +166,20 @@ buildStdenv.mkDerivation ({
>  
>    inherit src unpackPhase meta;
>  
> +  # add profiling and a second configure phase if we build with pgo

> Nah, I don't think firefox has been reproducible for a long time now. It's just that it's impossible to be reproducible with PGO while it should be possible without.

\* I would assume not possible for something as complex as a browser but I would imagine a deterministically running program (like no multithreading influence, rerendering, etc.) would be able to be reproducibly PGO optimize.
