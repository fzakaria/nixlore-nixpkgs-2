From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 18 May 2022 19:06:21 +0000
Message-ID: <162484.rc876249269@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc875972190@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc875972190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r876249269
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/bundle.nix b/nixos/modules/services/web-servers/keter/bundle.nix
> @@ -0,0 +1,35 @@
> [...]
> +  exePkg,
> +  executable, gnutar, writeTextFile, lib, stdenv, ... }:
> +
> +let
> +  str.stanzas = [{
> +    # we just use nix as an absolute path so we're not bundling any binaries
> +    type = "webapp";
> +    exec = "${exePkg}/bin/${executable}";

I did this and removed the default, took me a while to figure out how to get the tests to work because the new keter version has better error response handling.
