From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mercurial: 5.9.3 -> 6.0.1, enable check phase
Date: Thu, 06 Jan 2022 07:47:02 +0000
Message-ID: <146451.rc779355957@nixpkgs.nixlore.dev>
In-Reply-To: <146451.patch.8e39c0f750f9@nixpkgs.nixlore.dev>
References: <146451@nixpkgs.nixlore.dev> <146451.patch.8e39c0f750f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146451#discussion_r779355957
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
> @@ -47,6 +62,25 @@ let
>      makeFlags = [ "PREFIX=$(out)" ]
>        ++ lib.optional rustSupport "PURE=--rust";
>  
> +    doCheck = stdenv.isLinux;

Please leave a comment as to why you're disabling tests on not-Linux.
