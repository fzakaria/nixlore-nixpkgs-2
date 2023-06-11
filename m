From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive_latest: init at 2023.20230606
Date: Sun, 11 Jun 2023 19:31:27 +0000
Message-ID: <236382.rc1225906911@nixpkgs.nixlore.dev>
In-Reply-To: <236382.patch.60b9879dfed5@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev> <236382.patch.60b9879dfed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382#discussion_r1225906911
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
> @@ -1,8 +1,8 @@
> -{ lib, runCommand, fetchurl, file, texlive, writeShellScript }:
> +{ lib, runCommand, fetchurl, file, texlive, writeShellScript, isLatest ? false }:
>  
>  {
>  
> -  tlpdbNix = runCommand "texlive-test-tlpdb-nix" {
> +  tlpdbNix = if isLatest then null else runCommand "texlive-test-tlpdb-nix" {

Once the rest of the PR has stabilized: `isLatest` should be replaced by an appropriate test that checks `latest-diff.nix`.
