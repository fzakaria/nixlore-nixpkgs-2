From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 13.7.4 -> 13.8.4
Date: Fri, 12 Feb 2021 01:02:23 +0000
Message-ID: <112836.c777898687@nixpkgs.nixlore.dev>
In-Reply-To: <112836@nixpkgs.nixlore.dev>
References: <112836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112836#issuecomment-777898687
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112836` at 00b133e4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gitlab
- gitlab-ee

  3 packages built:

- gitaly <https://gist.github.com/53b7ecffd57221fe2b4f4341ea10f1a1>
- gitlab-shell <https://gist.github.com/23b68af533f5d7bfe529f6d03354941d>
- gitlab-workhorse <https://gist.github.com/420026fda8ae821192f8033ebe22224b>

  3 suggestions:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/version-management/gitlab/gitlab-workhorse/default.nix:17:3:
```
   |
17 |   buildFlagsArray = "-ldflags=-X main.Version=${version}";
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/version-management/gitlab/gitaly/default.nix:30:23:
```
   |
30 |           patches = [ ../fix-grpc-ar.patch ];
   |                       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/version-management/gitlab/gitlab-shell/default.nix:15:15:
```
   |
15 |   patches = [ ./remove-hardcoded-locations.patch ];
   |               ^
```
