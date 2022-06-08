From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 08 Jun 2022 18:10:15 +0000
Message-ID: <162484.rc892711865@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc884257818@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc884257818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r892711865
X-GitHub-Login: jappeace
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

there are several options available: https://github.com/snoyberg/keter/blob/master/src/Keter/Config/V10.hs#L224
but I'm not sure if it's a good idea to support these.
We only use the webapp configuration at supercede because it solves a relatively hard problem of app loading:
Keep old app running, swap the app ports once the new one has finsihed booting

but the other options allow you to configure keter as an nginx replacement (with static-files or reverse-proxy), and as a background task manager.
To do that we'd need to make the rest of the stanza modifiable as well and I'm not sure if it's worth the effort.
