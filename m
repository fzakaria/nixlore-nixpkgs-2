From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsverity-utils: init at 1.5
Date: Fri, 27 May 2022 09:40:56 +0000
Message-ID: <154572.rc883450271@nixpkgs.nixlore.dev>
In-Reply-To: <154572.rc880790442@nixpkgs.nixlore.dev>
References: <154572@nixpkgs.nixlore.dev> <154572.rc880790442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154572#discussion_r883450271
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fsverity-utils/default.nix b/pkgs/os-specific/linux/fsverity-utils/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv
> +, lib
> +, fetchgit
> +, openssl
> +, enableShared ? !stdenv.hostPlatform.isStatic
> +, enableManpages ? false

so to override you could do

```
fsverity-utils.overrideAttrs(oa: {
  nativeBuildInputs = [ ];
  installTargets = [ "install" ];
})
```

but if something then gets added to `nativeBuildInputs` or `installTargets` you'd have to copy it over by hand. Or maybe do some weird filter of the old attributes? :shrug:

---

worst case the non-default override doesn't work and people have to do the above themselves. and I don't mind maintaining it
