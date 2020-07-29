From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cfssl: 1.3.2 -> 1.4.1
Date: Wed, 29 Jul 2020 19:10:30 +0000
Message-ID: <94123.rc462525841@nixpkgs.nixlore.dev>
In-Reply-To: <94123.rc462424204@nixpkgs.nixlore.dev>
References: <94123@nixpkgs.nixlore.dev> <94123.rc462424204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94123#discussion_r462525841
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cfssl/default.nix b/pkgs/tools/security/cfssl/default.nix
> @@ -1,29 +1,41 @@
> [...]
> -  # https://github.com/cloudflare/cfssl/pull/923 is merged
> -  # remove patch when it becomes part of a release.
> -  patches = [
> -    (fetchpatch {
> -      url    = "https://github.com/cloudflare/cfssl/commit/7e13f60773c96644db9dd8d342d42fe3a4d26f36.patch";
> -      sha256 = "1z2v2i8yj7qpj8zj5f2q739nhrr9s59jwzfzk52wfgssl4vv5mn5";
> -    })
> +  subPackages = [

`find . -type f -name \*$type.go -exec dirname {} \; | grep -v "/vendor/" | sort --unique` would match a lot more which is not intended for (direct) build.
