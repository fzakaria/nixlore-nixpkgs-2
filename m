From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libredirect: add more wrappers
Date: Tue, 31 Jan 2023 22:27:51 +0000
Message-ID: <212678.rc1092548614@nixpkgs.nixlore.dev>
In-Reply-To: <212678.rc1092519675@nixpkgs.nixlore.dev>
References: <212678@nixpkgs.nixlore.dev> <212678.rc1092519675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212678#discussion_r1092548614
X-GitHub-Login: risicle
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

No I agree, we should generally add things as we find the need.
