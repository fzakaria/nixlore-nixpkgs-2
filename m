From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Move package overrides to build-support
Date: Thu, 04 May 2023 13:44:20 +0000
Message-ID: <229861.c1534809044@nixpkgs.nixlore.dev>
In-Reply-To: <229861@nixpkgs.nixlore.dev>
References: <229861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229861#issuecomment-1534809044
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure how relevant it is to this PR, but how would the package-overrides work when build support for dart is added? Would there be 2 `package-overrides` directories (one in `build-support/flutter` and another in `build-support/dart`)? Or will it be better to keep a single `package-overrides` directory in `build-support/dart`?

That's a good point. I was thinking about build-time C dependencies for Flutter apps when I first made the override system, but it is useful for supplying runtime dependencies for all FFI applications as well.

After #229770 is merged, I think it would make sense to move the override files to `dart/package-overrides`, implement the override system and `runtimeDependencies` wrapper in `buildDartPackage`, and then rebase `buildFlutterApplication` on top of `buildDartPackage` with a custom `buildScript`.
