From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libredirect: add more wrappers
Date: Tue, 31 Jan 2023 22:14:07 +0000
Message-ID: <212678.rc1092537967@nixpkgs.nixlore.dev>
In-Reply-To: <212678.rc1092519675@nixpkgs.nixlore.dev>
References: <212678@nixpkgs.nixlore.dev> <212678.rc1092519675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212678#discussion_r1092537967
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/test.c b/pkgs/build-support/libredirect/test.c
> @@ -76,6 +82,20 @@ int main(int argc, char *argv[])
> [...]
> +#ifndef __APPLE__
> +    assert(fstatat64(123, TESTPATH, &testsb64, 0) != -1);
> +#endif
> +#ifdef __linux__
> +    assert(statx(123, TESTPATH, 0, STATX_ALL, &testsbx) != -1);
> +#endif
> +
> +    assert(getcwd(buf, PATH_MAX) != NULL);

I had that thought too. There's a certain amount of surrealism that libredirect introduces that makes it hard for whatever it wraps to understand where on the filesystem it's operating. Even anything that looks in /proc/mounts with a redirected path could get confused by where it _physically_ exists.

Given the amount of hackery involved, I think my personal inclination -- and how I'm using libredirect -- is that it should really only be used to work around crappy builds that can't be patched normally. But I do see it's also used when running some distributed binaries. It feels like only a matter of time until those do something really unexpected.

Another thought I had was that perhaps it should present the redirected paths as symlinks to the real ones. I know some software is picky about symlinks though.

All of that said, I can add a `getcwd` wrapper to this PR if you think it'd be good to pair with the `chdir` one. But I think policy-wise it's worth reevaluating whether this is something we want to ship outside of build environments too. What do you think?
