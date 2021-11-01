From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_polkit:_0.119_=E2=86=92_0.120?=
Date: Mon, 01 Nov 2021 12:55:18 +0000
Message-ID: <143834.rc740189309@nixpkgs.nixlore.dev>
In-Reply-To: <143834.patch.527b98a125d3@nixpkgs.nixlore.dev>
References: <143834@nixpkgs.nixlore.dev> <143834.patch.527b98a125d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143834#discussion_r740189309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -12,22 +33,25 @@
> [...]
> +    sha256 = "oEaRf1g13zKMD+cP1iwIA6jaCDwvNfGy2i8xY8vuVSo=";
>    };
>  
> -  patches = [
> +  patches = lib.optionals stdenv.hostPlatform.isMusl [
>      # Make netgroup support optional (musl does not have it)
>      # Upstream MR: https://gitlab.freedesktop.org/polkit/polkit/merge_requests/10
>      # We use the version of the patch that Alpine uses successfully.

Is this causing any issues? If not I would like to keep it applied all the time that it does not bitrot.
