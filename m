From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor: refactor jruby to allow multiple versions
Date: Fri, 07 Aug 2020 16:32:57 +0000
Message-ID: <94876.rc467146591@nixpkgs.nixlore.dev>
In-Reply-To: <94876.patch.1846317dc9c0@nixpkgs.nixlore.dev>
References: <94876@nixpkgs.nixlore.dev> <94876.patch.1846317dc9c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94876#discussion_r467146591
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
> @@ -1,63 +1,26 @@
> [...]
> -    maintainers = [ maintainers.fzakaria ];
> -  };
> -};
> -in jruby.overrideAttrs (oldAttrs: {
> -  passthru = oldAttrs.passthru // {
> -    devEnv = callPackage ../ruby/dev.nix {
> -      ruby = jruby;
> -    };

This is unnecessary and inlined within the generic builder.
It relies on "self" to be self-referential to the ruby it's building.
