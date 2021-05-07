From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: 1.0.0 -> 2.0.1
Date: Fri, 07 May 2021 02:54:28 +0000
Message-ID: <98983.c834022434@nixpkgs.nixlore.dev>
In-Reply-To: <98983@nixpkgs.nixlore.dev>
References: <98983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98983#issuecomment-834022434
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch this to build using `buildGoModule` rather than `buildBazelPackage`. The instructions in the repo say to use bazel, but looking at the bazel files the only difference is that `main.gitCommit` isn't set, which we probably don't want to set anyway, since it doesn't really correspond to what upstream would consider a regular build at that commit.

Building using `buildBazelPackage` seems to be hard because of https://github.com/bazelbuild/rules_go/issues/2377, which will require patching our own nix based go toolchain into the build.
