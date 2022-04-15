From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] codeql: 2.8.2 -> 2.8.5
Date: Fri, 15 Apr 2022 04:12:21 +0000
Message-ID: <168571.rc851045516@nixpkgs.nixlore.dev>
In-Reply-To: <168571.patch.96e14fcd702d@nixpkgs.nixlore.dev>
References: <168571@nixpkgs.nixlore.dev> <168571.patch.96e14fcd702d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168571#discussion_r851045516
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
> @@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
>      jdk11
>      stdenv.cc.cc.lib
>      curl
> +    lttng-ust

I'm not sure how I feel about adding a speculative dependency when it's not strictly necessary for today's build. Increases the closure for no particular reason. Seems more prudent to just add it when the upstream maintainers change their build process. Also, is there a reference upstream issue/patch to link to?
