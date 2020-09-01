From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: add patch to allow 0555 permissions
Date: Tue, 01 Sep 2020 10:36:53 +0000
Message-ID: <96626.rc481041952@nixpkgs.nixlore.dev>
In-Reply-To: <96626.rc479729018@nixpkgs.nixlore.dev>
References: <96626@nixpkgs.nixlore.dev> <96626.rc479729018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96626#discussion_r481041952
X-GitHub-Login: jtojnar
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

Could you also clarify whether there is an upstream issue or pull request?
