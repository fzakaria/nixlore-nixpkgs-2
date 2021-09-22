From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Add an environment variable for specifying an NSS search path
Date: Wed, 22 Sep 2021 16:31:27 +0000
Message-ID: <111194.rc714117190@nixpkgs.nixlore.dev>
In-Reply-To: <111194.patch.da3471fc772e@nixpkgs.nixlore.dev>
References: <111194@nixpkgs.nixlore.dev> <111194.patch.da3471fc772e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111194#discussion_r714117190
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/nss-path.patch b/pkgs/development/libraries/glibc/nss-path.patch
> @@ -0,0 +1,50 @@
> [...]
> ++	  const char *pos = nss_path;
> ++
> ++	  while (*pos)
> ++	    {
> ++	      const char *end = __strchrnul(pos, ':');
> ++	      if (pos != end)
> ++		{
> ++		  char shlib_path[1024];

How about:

```suggestion
+		  char shlib_path[PATH_MAX];
```

Not that it PATH_MAX is not a lie..
