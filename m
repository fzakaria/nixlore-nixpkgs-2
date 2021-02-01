From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beam-modules: add fetch-mix-deps
Date: Mon, 01 Feb 2021 00:45:08 +0000
Message-ID: <107440.rc567512366@nixpkgs.nixlore.dev>
In-Reply-To: <107440.rc567463848@nixpkgs.nixlore.dev>
References: <107440@nixpkgs.nixlore.dev> <107440.rc567463848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107440#discussion_r567512366
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -0,0 +1,44 @@
> +{ stdenvNoCC, elixir, hex, rebar, rebar3, cacert, git }:
> +
> +{ name, version, sha256, src, mixEnv ? "prod", debug ? false, meta ? { } }:

I think you meant 'two' inputs. If you did here is what I think.
This confuses me too. I checked mostly how fetch rebar was implemented.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/beam-modules/fetch-rebar-deps.nix
The rationale I think is that you want to be able to make several versions of the function.
For example, there is a problem with rebar3 version 3.14 and elixir 1.11
You can make a version fetchMix and a fetchMixRebar3_14 or something.
This is how I understood it. I'm open to suggestions.
