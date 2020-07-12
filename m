From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 12 Jul 2020 20:26:23 +0000
Message-ID: <89572.rc453359731@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc453341381@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc453341381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r453359731
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -84,31 +161,82 @@ in
> [...]
> -        default = "";
> -        type = types.lines;
> -        description = ''
> -          Extra unbound config. See
> -          <citerefentry><refentrytitle>unbound.conf</refentrytitle><manvolnum>8
> -          </manvolnum></citerefentry>.
> +      settings = mkOption {
> +        type = with types; submodule settingsSubmodule;

> could have used a more generic approach

@aanderse As stated in the RFC it's perfectly fine (and IMHO even mandatory) to keep those for common options (and I think that `server`/`forward-zone`/etc can be considered common).
