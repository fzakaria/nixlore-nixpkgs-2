From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fritzing: Use wrapQtAppsHook
Date: Fri, 05 Jun 2020 04:34:36 +0000
Message-ID: <89117.c639252775@nixpkgs.nixlore.dev>
In-Reply-To: <89117@nixpkgs.nixlore.dev>
References: <89117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89117#issuecomment-639252775
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got this on NixOS:
```
src/version/partschecker.cpp: In static member function 'static bool PartsChecker::newPartsAvailable(const QString&, const QString&, bool, QString&, PartsCheckerResult&)':
src/version/partschecker.cpp:129:71: error: too few arguments to function 'int git_remote_connect(git_remote*, git_direction, const git_remote_callbacks*, const git_proxy_options*, const git_strarray*)'
  129 |     error = git_remote_connect(remote, GIT_DIRECTION_FETCH, &callbacks);
      |                                                                       ^
In file included from /nix/store/glrmvdybni2ial8prlp9k7bxqh6fsd4w-libgit2-1.0.0/include/git2/clone.h:14,
                 from /nix/store/glrmvdybni2ial8prlp9k7bxqh6fsd4w-libgit2-1.0.0/include/git2.h:21,
                 from src/version/partschecker.cpp:43:
/nix/store/glrmvdybni2ial8prlp9k7bxqh6fsd4w-libgit2-1.0.0/include/git2/remote.h:339:17: note: declared here
  339 | GIT_EXTERN(int) git_remote_connect(git_remote *remote, git_direction direction, const git_remote_callbacks *callbacks, const git_proxy_options *proxy_opts, const git_strarray *custom_headers);
      |                 ^~~~~~~~~~~~~~~~~~
make[1]: *** [Makefile.Release:4040: release/partschecker.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: Leaving directory '/build/source'
make: *** [Makefile:42: release] Error 2
builder for '/nix/store/hszgiaw0yrxmdf20k19pg5c6qvgid7sh-fritzing-0.9.3b.drv' failed with exit code 2
error: build of '/nix/store/hszgiaw0yrxmdf20k19pg5c6qvgid7sh-fritzing-0.9.3b.drv' failed
```
