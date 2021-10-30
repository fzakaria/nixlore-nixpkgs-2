From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meshcentral: 0.8.98 -> 0.9.50
Date: Sat, 30 Oct 2021 09:25:05 +0000
Message-ID: <143504.rc739630946@nixpkgs.nixlore.dev>
In-Reply-To: <143504.patch.c7d9f452b8a2@nixpkgs.nixlore.dev>
References: <143504@nixpkgs.nixlore.dev> <143504.patch.c7d9f452b8a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143504#discussion_r739630946
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/meshcentral/yarn.nix b/pkgs/tools/admin/meshcentral/yarn.nix
> @@ -1,60 +1,148 @@
> -{ fetchurl, fetchgit, linkFarm, runCommand, gnutar }: rec {
> +{ fetchurl, fetchgit, linkFarm, runCommandNoCC, gnutar }: rec {

You should use `yarn2nix` from `master`, this doesn't evaluate anymore because `runCommandNoCC` is deprecated and thus the ofborg eval-check fails.

Yes, it's painful and I really dislike this decision, but that's where we are :)
