From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mjolnir: init at 1.1.20, nixos/mjolnir: init, nixos/pantalaimon: init
Date: Mon, 14 Jun 2021 15:31:19 +0000
Message-ID: <123896.rc651055327@nixpkgs.nixlore.dev>
In-Reply-To: <123896.rc651041787@nixpkgs.nixlore.dev>
References: <123896@nixpkgs.nixlore.dev> <123896.rc651041787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123896#discussion_r651055327
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mjolnir.nix b/nixos/modules/services/matrix/mjolnir.nix
> @@ -0,0 +1,239 @@
> +{ config, lib, pkgs, ... }:

Had something similar happen when starting up mjolnir and pantalaimon wasn't ready to serve requests yet. The mjolnir process exited with status 0 as well (https://github.com/NixOS/nixpkgs/pull/123896#discussion_r637407051).

Looking at the node warning however, it seems like the mjolnir code doesn't catch that promise rejection. Will try to identify where the check is missing and try to create a patch upstream.
