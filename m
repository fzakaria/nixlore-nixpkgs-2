From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/vault: init
Date: Thu, 01 Sep 2022 22:51:36 +0000
Message-ID: <129426.rc961160965@nixpkgs.nixlore.dev>
In-Reply-To: <129426.rc961160683@nixpkgs.nixlore.dev>
References: <129426@nixpkgs.nixlore.dev> <129426.rc961160683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129426#discussion_r961160965
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/vault/keys.nix b/nixos/modules/security/vault/keys.nix
> @@ -0,0 +1,420 @@
> [...]
> +              in
> +                  buildKey ''cat "${key.folder}/.${default.id}.tmp" | ${pkgs.jq}/bin/jq -j -r '.["${sink.kv.field}"]' > "${dest}"'' dest default.id
> +
> +                  # fallback to regular
> +                  else buildStandaloneKey))
> +
> +                  # remove the temporary files, but not for external keys as we might need to re-render them
> +                  # TODO: could we actually just do this for all keys, i.e. not remove the tempfiles?

can we write a NixOS test exerting an external key which require a rerender?
