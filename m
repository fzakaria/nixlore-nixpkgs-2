From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rufo (Ruby formatter): init at 0.12.0
Date: Tue, 20 Oct 2020 23:43:29 +0000
Message-ID: <100663.rc508903302@nixpkgs.nixlore.dev>
In-Reply-To: <100663.rc508519313@nixpkgs.nixlore.dev>
References: <100663@nixpkgs.nixlore.dev> <100663.rc508519313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100663#discussion_r508903302
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rufo/default.nix b/pkgs/development/tools/rufo/default.nix
> @@ -0,0 +1,16 @@
> +{ bundlerEnv, bundlerUpdateScript, ruby, lib }:
> +
> +bundlerEnv {

Actually RuboCop is defined twice, in both ways: `pkgs.rubocop` uses `bundlerEnv`, while `pkgs.rubyPackages.rubocop` uses the `withPackages` system.

It looks like the `withPackages` system is intended to updated by a [script](https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update-ruby-packages), not edited manually, which would mean updating every package in order to add one. It also seems it’s not really being used or [maintained](https://github.com/NixOS/nixpkgs/commits/master/pkgs/top-level/ruby-packages.nix).

So I’ve updated this using `bundlerApp`. Thanks!
