From: "luna-spirito" <luna-spirito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alfis: Add support for GUI dialogs
Date: Thu, 04 Nov 2021 22:05:53 +0000
Message-ID: <144635.rc743235864@nixpkgs.nixlore.dev>
In-Reply-To: <144635.rc743231647@nixpkgs.nixlore.dev>
References: <144635@nixpkgs.nixlore.dev> <144635.rc743231647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144635#discussion_r743235864
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/alfis/default.nix b/pkgs/applications/blockchains/alfis/default.nix
> @@ -1,6 +1,5 @@
> -{ stdenv, lib, fetchFromGitHub, rustPlatform, pkg-config
> -, withGui ? true, webkitgtk, Cocoa, WebKit
> -}:
> +{ stdenv, lib, fetchFromGitHub, rustPlatform, pkg-config, withGui ? true

`withGui` is used to determine whether the user wants to turn GUI on for the `alfis` application. It is not connected specifically to linux.

This PR is meant just to _extend_ capabilities of already existing GUI by adding GUI dialogs, and it does not introduce `withGui` — it was already introduced earlier to make two separate derivations (`alfis` and `alfis-nogui`).
