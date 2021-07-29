From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 14.1.0 -> 14.1.1
Date: Thu, 29 Jul 2021 21:42:10 +0000
Message-ID: <131952.c889480093@nixpkgs.nixlore.dev>
In-Reply-To: <131952@nixpkgs.nixlore.dev>
References: <131952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131952#issuecomment-889480093
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131952` at 5a69fb93 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- gitlab
- gitlab-ee

  2 packages built successfully:

- gitaly
- gitlab-workhorse

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/version-management/gitlab/gitaly/default.nix:18:23:
```
   |
18 |           patches = [ ../fix-grpc-ar.patch ];
   |                       ^
```
- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/applications/version-management/gitlab/gitaly/default.nix:1:25:
```
  |
1 | { lib, fetchFromGitLab, fetchFromGitHub, buildGoModule, ruby
  |                         ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

git is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix:20:3:
```
   |
20 |   buildInputs = [ git ];
   |   ^
```
