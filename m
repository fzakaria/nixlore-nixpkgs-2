From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/make-options-doc: link manpages
Date: Mon, 02 Jan 2023 22:30:49 +0000
Message-ID: <208762.rc1060202432@nixpkgs.nixlore.dev>
In-Reply-To: <208762.patch.f61e538c432a@nixpkgs.nixlore.dev>
References: <208762@nixpkgs.nixlore.dev> <208762.patch.f61e538c432a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208762#discussion_r1060202432
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -130,6 +130,8 @@ in rec {
>          if baseOptionsJSON == null
>          then builtins.toFile "base.json" "{}"
>          else baseOptionsJSON;
> +
> +      NIXPKGS_PATH = pkgs.path;

@roberth should this be `toString`ed or something to avoid copying?
