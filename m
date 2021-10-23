From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] discourse: Fix the public directory path reported by Discourse
Date: Sat, 23 Oct 2021 00:02:48 +0000
Message-ID: <142615.c950020528@nixpkgs.nixlore.dev>
In-Reply-To: <142615@nixpkgs.nixlore.dev>
References: <142615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142615#issuecomment-950020528
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142615` at 23e841c5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- discourse
- discourseAllPlugins

--------

Result of `nixpkgs-review pr 142615` at 23e841c5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- discourse
- discourseAllPlugins

  4 suggestions:

- warning: unused-argument

Unused argument: `meta`.
Near pkgs/servers/web-apps/discourse/default.nix:58:7:
```
   |
58 |     , meta ? null
   |       ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bundler is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/discourse/default.nix:235:5:
```
    |
235 |     buildInputs = [
    |     ^
```
- warning: unused-argument

Unused argument: `replace`.
Near pkgs/servers/web-apps/discourse/default.nix:4:9:
```
  |
4 | , ruby, replace, gzip, gnutar, git, cacert, util-linux, gawk
  |         ^
```
- warning: unused-argument

Unused argument: `src`.
Near pkgs/servers/web-apps/discourse/default.nix:61:7:
```
   |
61 |     , src
   |       ^
```
