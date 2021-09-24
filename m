From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] discourse: enable restoring backups bigger than RAM
Date: Fri, 24 Sep 2021 15:32:06 +0000
Message-ID: <139323.c926720779@nixpkgs.nixlore.dev>
In-Reply-To: <139323@nixpkgs.nixlore.dev>
References: <139323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139323#issuecomment-926720779
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139323` at d3bee2a6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- discourse
- discourseAllPlugins

--------

Result of `nixpkgs-review pr 139323` at d3bee2a6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- discourse
- discourseAllPlugins

  4 suggestions:

- warning: unused-argument

Unused argument: `meta`.
Near pkgs/servers/web-apps/discourse/default.nix:56:7:
```
   |
56 |     , meta ? null
   |       ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bundler is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/web-apps/discourse/default.nix:233:5:
```
    |
233 |     buildInputs = [
    |     ^
```
- warning: unused-argument

Unused argument: `src`.
Near pkgs/servers/web-apps/discourse/default.nix:59:7:
```
   |
59 |     , src
   |       ^
```
- warning: unused-argument

Unused argument: `replace`.
Near pkgs/servers/web-apps/discourse/default.nix:4:9:
```
  |
4 | , ruby, replace, gzip, gnutar, git, cacert, util-linux, gawk
  |         ^
```
