From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost182: init at 1.82.0
Date: Sat, 22 Apr 2023 05:44:08 +0000
Message-ID: <227057.c1518520574@nixpkgs.nixlore.dev>
In-Reply-To: <227057@nixpkgs.nixlore.dev>
References: <227057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227057#issuecomment-1518520574
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I've found, @NickCao:

* The run succeeds on darwin (both x86_64 and aarch64) but fails on linux (both x86_64 and aarch64).
* The cause for the failure on linux is: `./bootstrap.sh: line 13: /build/boost_1_82_0/tools/build/src/engine/build.sh: not found`
* Inspecting `boostrap.sh` `$my_dir/tools/build/src/engine/build.sh` is called on [on line 229](https://github.com/boostorg/boost/blob/master/bootstrap.sh#L229)
* `my_dir` is set using `my_dir=$(dirname $0)` on [line 195](https://github.com/boostorg/boost/blob/master/bootstrap.sh#L195)
* The last change to `bootstrap.sh` was 2 years ago
* Inspecting `$src` from `nix shell nixpkgs-dev#boost182` where `nixpkgs-dev` points to a local git repository with this PRs branch checked out, the `tools/build/src/engine/build.sh` file exists, i.e.:
```
% tar jtf $src | grep engine/build.sh
boost_1_82_0/tools/build/src/engine/build.sh
```

❓ Could this be an issue related to the test infrastructure and OfBorg rather than an issue with the boost derivation and its source?
