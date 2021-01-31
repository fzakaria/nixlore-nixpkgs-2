From: "groodt" <groodt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bazel_4: init at 4.0.0
Date: Sun, 31 Jan 2021 10:48:14 +0000
Message-ID: <106984.c770362216@nixpkgs.nixlore.dev>
In-Reply-To: <106984@nixpkgs.nixlore.dev>
References: <106984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106984#issuecomment-770362216
X-GitHub-Login: groodt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that `re2` started to appear as a dependency in the Bazel repo with this commit:
https://github.com/bazelbuild/bazel/commit/a74096f4523edd8bf600b74e51996bc22981df0b on 10 October 2020.

I believe the dependencies are as follows:
```
Bazel 4.0.0 -> grpc 1.32.0 -> re2 aecba11114cf1fac5497aeb844b6966106de3eb6
```

It appears that Bazel 3.3.1 (release on 1 July 2020) had no directly listed dependency on `re2`. So it appears the thread_local compilation error was not present in this version.

From what I can gather:
```
Bazel 3.3.1 -> grpc 1.20.0 (no re2 dependency)
```
