From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: add patch to allow 0555 permissions
Date: Tue, 01 Sep 2020 11:11:02 +0000
Message-ID: <96626.rc481058870@nixpkgs.nixlore.dev>
In-Reply-To: <96626.rc481041391@nixpkgs.nixlore.dev>
References: <96626@nixpkgs.nixlore.dev> <96626.rc481041391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96626#discussion_r481058870
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -33,25 +39,29 @@ stdenv.mkDerivation rec {
> [...]
> +      (
> +        let patch = fetchpatch {
> +          url = "https://github.com/linux-audit/audit-userspace/commit/d579a08bb1cde71f939c13ac6b2261052ae9f77e.patch";
> +          name = "Add-substitue-functions-for-strndupa-rawmemchr.patch";
> +          sha256 = "015bvzflg1s1k5viap30nznlpjj44a66khyc8yq0waa68qwvdlsd";
> +        };
> +        in
> +        runCommand "Add-substitue-functions-for-strndupa-rawmemchr.patch-fix-copyright-merge-conflict" { } ''

Yep, fixed as suggested :+1:
