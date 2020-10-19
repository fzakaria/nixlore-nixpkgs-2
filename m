From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: add patch to allow 0555 permissions
Date: Mon, 19 Oct 2020 19:52:27 +0000
Message-ID: <96626.rc508022455@nixpkgs.nixlore.dev>
In-Reply-To: <96626.rc479729018@nixpkgs.nixlore.dev>
References: <96626@nixpkgs.nixlore.dev> <96626.rc479729018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96626#discussion_r508022455
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
>    # TODO: Remove the musl patches when
>    #         https://github.com/linux-audit/audit-userspace/pull/25
>    #       is available with the next release.
> -  patches = stdenv.lib.optional stdenv.hostPlatform.isMusl [
> +  patches = [ ./allowed-permissions.patch ] ++ stdenv.lib.optional stdenv.hostPlatform.isMusl [

I created a PR for audit there: https://github.com/linux-audit/audit-userspace/pull/138

I'm not sure how open they're about this contributions, so let's see.
