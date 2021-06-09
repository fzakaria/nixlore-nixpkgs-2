From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Add an environment variable for specifying an NSS search path
Date: Wed, 09 Jun 2021 06:43:59 +0000
Message-ID: <111194.c857429433@nixpkgs.nixlore.dev>
In-Reply-To: <111194@nixpkgs.nixlore.dev>
References: <111194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111194#issuecomment-857429433
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to make the google-oslogin test work without nscd with a version of this.

> The default value is
> 
> /nix/run/glibc-nss-path/${out-hash}:/nix/run/glibc-nss-path
> 
> where out-hash is the hash part of glibc.out (e.g. /nix/run/glibc-nss-path/0cjq75a1cgwd7ccxsp9warzjax1kr7ag).

This creates problems for extra-utils, since it will be interpreted as a reference by Nix but nuke-refs can't remove it.

> The use of /nix/run rather than /run is because the user may have write access to /nix but not to /run. On NixOS, it's intended than /nix/run is a symlink / bind-mount to /run.

Hmm, I think it might be better to keep it in line with `/run/opengl-driver` for now, and maybe change both over to `/nix/run/...` later. Is this even a problem non-NixOS systems?
