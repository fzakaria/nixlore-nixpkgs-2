From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Sun, 23 May 2021 04:01:35 +0000
Message-ID: <123426.rc637482703@nixpkgs.nixlore.dev>
In-Reply-To: <123426.patch.a9b7300f6fac@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev> <123426.patch.a9b7300f6fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#discussion_r637482703
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/libredirect.c b/pkgs/build-support/libredirect/libredirect.c
> @@ -189,9 +190,85 @@ int posix_spawnp(pid_t * pid, const char * file,
> [...]
> +int execv(const char * path, char * const argv[])
>  {
> -    int (*execv_real) (const char *path, char *const argv[]) = dlsym(RTLD_NEXT, "execv");
> +    int (*execv_real) (const char * path, char * const argv[]) = dlsym(RTLD_NEXT, "execv");
>      char buf[PATH_MAX];
>      return execv_real(rewrite(path, buf), argv);
>  }
> +

Nice. We will be able to reuse this for brscan4 as well. I will keep that in mind. Might have implications on a couple other packages.
