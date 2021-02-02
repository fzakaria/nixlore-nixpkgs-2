From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Tue, 02 Feb 2021 09:25:00 +0000
Message-ID: <105439.c771495057@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-771495057
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed bazel may still be picking up xcrun from the host sometimes. There are nix patches around that already [#106984 (comment)](https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-764963717) but they don't cover all `xcrun` occurrences in bazel code [bazelbuild/bazel/search?q=xcrun&type=code](https://github.com/bazelbuild/bazel/search?q=xcrun&type=code) . We could try to override it more

Replacing every `xcrun` occurrence seems to be a tedious task, since you also would have to do this for the sub-builds too, right? Would it be better to replace `xcrun` itself with a script, which simply returns the nix tools depending on how it is run?
