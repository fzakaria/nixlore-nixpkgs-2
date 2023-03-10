From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add buildPlatformCanExecuteHostPlatform
Date: Fri, 10 Mar 2023 09:38:04 +0000
Message-ID: <220435.rc1132151241@nixpkgs.nixlore.dev>
In-Reply-To: <220435.rc1132068351@nixpkgs.nixlore.dev>
References: <220435@nixpkgs.nixlore.dev> <220435.rc1132068351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220435#discussion_r1132151241
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -77,6 +77,8 @@ let
>  
>    stdenv = (stdenv-overridable argsStdenv);
>  
> +  buildCanExecuteHost = buildPlatform.canExecute hostPlatform;

> There is certain charm of being able to grep for `hostPlatform` or `buildPlatform`

This is an excellent point.  I have pushed another commit which changes the name to `buildPlatformCanExecuteHostPlatform`.  It's more verbose, but greppability matters.

And yes, I think those `inherit (hostPlatform)`s should be deleted too.
