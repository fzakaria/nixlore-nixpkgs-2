From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Sun, 29 May 2022 11:49:03 +0000
Message-ID: <162484.rc884257818@nixpkgs.nixlore.dev>
In-Reply-To: <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r884257818
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/bundle.nix b/nixos/modules/services/web-servers/keter/bundle.nix
> @@ -0,0 +1,41 @@
> [...]
> +, stdenv
> +, ...
> +}:
> +
> +let
> +  str.stanzas = [{
> +    # we just use nix as an absolute path so we're not bundling any binaries
> +    type = "webapp";

I don't know much about keter, but what if someone wants a different configuration? You should expose this `str` thing. (And maybe name it better?)
