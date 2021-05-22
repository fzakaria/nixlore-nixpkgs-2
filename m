From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_4: 4.0.0 -> 4.1.0
Date: Sat, 22 May 2021 08:12:36 +0000
Message-ID: <123895.c846373083@nixpkgs.nixlore.dev>
In-Reply-To: <123895@nixpkgs.nixlore.dev>
References: <123895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123895#issuecomment-846373083
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a quick look into suggestions:
- added pre/post hooks invocations
- changed `grep /bin` with `grep /bin/`
- some unused substitutions are false positive and/or about /bin/ mentioned in comments/docs
- in bazel source code there seems to be more (/usr)/bin/ references, but hard to tell if it is an issue or changed since 3.7 or 4.0
- especially unclear with [getconf on darwin](https://github.com/bazelbuild/bazel/blob/4.1.0/src/main/java/com/google/devtools/build/lib/sandbox/DarwinSandboxedSpawnRunner.java#L55), so let's maybe rely on tests & user tests for now
