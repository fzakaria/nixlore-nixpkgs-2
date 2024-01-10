From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bazel-watcher
Date: Wed, 10 Jan 2024 12:06:59 +0000
Message-ID: <253706.c1884726707@nixpkgs.nixlore.dev>
In-Reply-To: <253706@nixpkgs.nixlore.dev>
References: <253706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253706#issuecomment-1884726707
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several errors like this locally and in https://hydra.nixos.org/build/245701308/nixlog/7:

```
ERROR: An error occurred during the fetch of repository 'com_github_mattn_go_shellwords':
   Traceback (most recent call last):
        File "/private/tmp/nix-build-bazel-watcher-0.23.1-deps.tar.gz.drv-0/output/external/bazel_gazelle/internal/go_repository.bzl", line 247, column 17, in _go_repository_impl
                fail("failed to fetch %s: %s" % (ctx.name, result.stderr))
Error in fail: failed to fetch com_github_mattn_go_shellwords: fetch_repo: github.com/mattn/go-shellwords@v1.0.10: GOPROXY list is not the empty string, but contains no entries
ERROR: /private/tmp/nix-build-bazel-watcher-0.23.1-deps.tar.gz.drv-0/source/WORKSPACE:78:16: fetching go_repository rule //external:com_github_mattn_go_shellwords: Traceback (most recent call last):
        File "/private/tmp/nix-build-bazel-watcher-0.23.1-deps.tar.gz.drv-0/output/external/bazel_gazelle/internal/go_repository.bzl", line 247, column 17, in _go_repository_impl
                fail("failed to fetch %s: %s" % (ctx.name, result.stderr))
Error in fail: failed to fetch com_github_mattn_go_shellwords: fetch_repo: github.com/mattn/go-shellwords@v1.0.10: GOPROXY list is not the empty string, but contains no entries
ERROR: /private/tmp/nix-build-bazel-watcher-0.23.1-deps.tar.gz.drv-0/source/internal/ibazel/lifecycle_hooks/BUILD:3:11: no such package '@com_github_mattn_go_shellwords//': failed to fetch com_github_mattn_go_shellwords: fetch_repo: github.com/mattn/go-shellwords@v1.0.10: GOPROXY list is not the empty string, but contains no entries
 and referenced by '//internal/ibazel/lifecycle_hooks:lifecycle_hooks'
ERROR: /private/tmp/nix-build-bazel-watcher-0.23.1-deps.tar.gz.drv-0/source/internal/ibazel/live_reload/BUILD:3:11: no such package '@com_github_jaschaephraim_lrserver//': failed to fetch com_github_jaschaephraim_lrserver: fetch_repo: github.com/jaschaephraim/lrserver@v0.0.0-20171129202958-50d19f603f71: GOPROXY list is not the empty string, but contains no entries
 and referenced by '//internal/ibazel/live_reload:live_reload'
ERROR: /private/tmp/nix-build-bazel-watcher-0.23.1-deps.tar.gz.drv-0/source/internal/ibazel/fswatcher/fsnotify/BUILD:17:11: no such package '@com_github_fsnotify_fsnotify//': failed to fetch com_github_fsnotify_fsnotify: fetch_repo: github.com/fsnotify/fsnotify@v1.5.4: GOPROXY list is not the empty string, but contains no entries
 and referenced by '//internal/ibazel/fswatcher/fsnotify:fsnotify'
```
