From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segyio: init at 1.9.9
Date: Tue, 26 Apr 2022 14:46:03 +0000
Message-ID: <170113.rc858806899@nixpkgs.nixlore.dev>
In-Reply-To: <170113.patch.7346b0410045@nixpkgs.nixlore.dev>
References: <170113@nixpkgs.nixlore.dev> <170113.patch.7346b0410045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170113#discussion_r858806899
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  version = "1.9.9";
> +
> +  postPatch = ''
> +    # Removing unecessary build dependency
> +    substituteInPlace python/setup.py --replace "'pytest-runner'," ""
> +
> +    # Fixing bug: This MINSIGSTKSZ is nowhere to be found inside the code base, so I removed this expression
> +    substituteInPlace external/catch2/catch/catch.hpp --replace "32768 >= MINSIGSTKSZ ? 32768 : MINSIGSTKSZ" "32768"

From searching, this seems to be an recently issue with a change in recent versions of `glibc`: https://sourceware.org/git/?p=glibc.git;a=commit;h=6c57d320484988e87e446e2e60ce42816bf51d53

The better fix would be to do some check like this:

```C
/* Minimum stack size for a signal handler: SIGSTKSZ.  */
 # ifndef MINSIGSTKSZ
 # define MINSIGSTKSZ sysconf (_SC_SIGSTKSZ)
 # endif
```

Now, I am not saying you should fix it here, but it would be nice to report this problem upstream instead (saying that you're getting a build value with `glibc` `2.34` (our current version), and if you could have a PR opened there and using the PR as a patch here would be even better.

BTW, I think the current approach is fine, but we should also collaborate with upstream at this point.
