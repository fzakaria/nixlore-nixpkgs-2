From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: fix build on darwin
Date: Thu, 14 Jul 2022 15:27:16 +0000
Message-ID: <181353.rc921286974@nixpkgs.nixlore.dev>
In-Reply-To: <181353.rc921282085@nixpkgs.nixlore.dev>
References: <181353@nixpkgs.nixlore.dev> <181353.rc921282085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181353#discussion_r921286974
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbsd/darwin.patch b/pkgs/development/libraries/libbsd/darwin.patch
> @@ -11,20 +11,51 @@ index 09cb310..30c0e2a 100644
> [...]
> + __BEGIN_DECLS
> + int
> + gid_from_group(const char *, gid_t *);
> ++#if !HAVE_GROUP_FROM_GID
> + const char *
> + group_from_gid(gid_t, int);
> + __END_DECLS
> ++#endif

Nice catch! I fixed it below.
