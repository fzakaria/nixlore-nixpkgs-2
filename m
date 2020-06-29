From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nut: nut-scanner can't find dynamic libraries at runtime
Date: Mon, 29 Jun 2020 18:46:30 +0000
Message-ID: <91730.c651294756@nixpkgs.nixlore.dev>
In-Reply-To: <91730@nixpkgs.nixlore.dev>
References: <91730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91730#issuecomment-651294756
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LTDL_LIBRARY_PATH doesn't seem to work either.  The GNU docs state that "If filename is not an absolute path...", and nut-scanner constructs absolute paths based on the prefixes below:

```
/* FIXME: would be good to get more from /etc/ld.so.conf[.d] */
char * search_paths[] = {
	LIBDIR,
	"/usr/lib64",
	"/lib64",
	"/usr/lib",
	"/lib",
	"/usr/local/lib",
	NULL
};

...

snprintf(current_test_path, LARGEBUF, "%s/%s", search_paths[index], dirp->d_name);
```
