From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aribb25: init at 0.2.7
Date: Sun, 04 Oct 2020 08:11:37 +0000
Message-ID: <96553.rc499218487@nixpkgs.nixlore.dev>
In-Reply-To: <96553.patch.954cf0795c74@nixpkgs.nixlore.dev>
References: <96553@nixpkgs.nixlore.dev> <96553.patch.954cf0795c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96553#discussion_r499218487
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aribb25/default.nix b/pkgs/development/libraries/aribb25/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    pkgconfig
> +  ] ++ lib.optional stdenv.isDarwin xcbuild;
> +  buildInputs = if stdenv.isDarwin then [ PCSC ] else [ pcsclite ];
> +
> +  patches = let
> +    url = commit: "https://code.videolan.org/videolan/${pname}/-/commit/${commit}.diff";
> +  in [
> +    (fetchpatch {

One minor nit: Its always nice to give a few words of explanation and/or an upstream PR link in a comment. This information probably got lost on accident when you switched from PR-patch to commits. Its not worth another review iteration, just for the future :)
