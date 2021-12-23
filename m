From: "jacobfoard" <jacobfoard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel_4 install check fails on aarch64-darwin
Date: Thu, 23 Dec 2021 20:41:35 +0000
Message-ID: <145587.c1000515319@nixpkgs.nixlore.dev>
In-Reply-To: <145587@nixpkgs.nixlore.dev>
References: <145587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145587#issuecomment-1000515319
X-GitHub-Login: jacobfoard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The install check seems like it should work now with https://github.com/NixOS/nixpkgs/pull/151503 being merged in, but the cpp test is failing now, maybe some nix interaction with the fix that was put in for https://github.com/bazelbuild/bazel/issues/14273? As if if I use the latest `bazel_4` the test binary gets killed, but if I just build `//examples/cpp:hello-world` and try to run the resulting binary it is fine. 

However using the release bazel bin, it is able to compile and run the cpp test.

I wasn't able to track down what interaction there is between the tests and the normal executable, but happy to help debug if anyone has insight into that.
