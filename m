From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor: refactor jruby to allow multiple versions
Date: Fri, 07 Aug 2020 16:30:39 +0000
Message-ID: <94876.rc467145462@nixpkgs.nixlore.dev>
In-Reply-To: <94876.patch.1846317dc9c0@nixpkgs.nixlore.dev>
References: <94876@nixpkgs.nixlore.dev> <94876.patch.1846317dc9c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94876#discussion_r467145462
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10084,7 +10084,8 @@ in
>  
>    sourceFromHead = callPackage ../build-support/source-from-head-fun.nix {};
>  
> -  jruby = callPackage ../development/interpreters/jruby { };
> +  jruby-group = callPackage ../development/interpreters/jruby {};
> +  jruby = jruby-group.latest;

this keeps all packages that rely on JRuby still working and backwards compatible
