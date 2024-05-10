From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Fri, 10 May 2024 23:23:47 +0000
Message-ID: <143820.rc1597296358@nixpkgs.nixlore.dev>
In-Reply-To: <143820.r2050973030@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev> <143820.r2050973030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r1597296358
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-jobserver/nixos-jobserver.cpp b/pkgs/by-name/ni/nixos-jobserver/nixos-jobserver.cpp
> @@ -0,0 +1,463 @@
> [...]
> +
> +        if (fsetxattr(mfd, name, value, size, 0) == 0
> +                && fstat(mfd, &tmp) == 0) {
> +            jobserver_st.st_mode = S_IFREG | (tmp.st_mode & 07777);
> +            acl.emplace(value, value + size);
> +            fuse_reply_err(req, 0);
> +        } else {
> +            fuse_reply_err(req, errno);

maybe should log this a little bit better, since this appears to be likely shoving both statuses into one and not distinguishing which thing failed.
