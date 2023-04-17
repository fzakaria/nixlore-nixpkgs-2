From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Mon, 17 Apr 2023 09:23:42 +0000
Message-ID: <201027.c1511000993@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1511000993
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hydra cannot IFD so I don't think this is allowed in nixpkgs.

Well, that's disappointing. To avoid manually maintaining a list of dependencies in each application, I propose this solution:

Add a `depList` argument in `buildFlutterApplication` that should contain the contents of `dart pub deps --json`. The derivation used in `fetch-dart-deps` can be added as a passthru attribute in `buildFlutterApplication`.

The workflow for packaging a Flutter application would look like this:

1. Write the derivation with `buildFlutterApplication` (e.g. called `myFlutterDerivation`).
2. Build the `myFlutterDerivation.depList` derivation. This will generate a JSON file.
3. Add the JSON file to the `buildFlutterApplication` call's `depList` argument (via `builtins.fromJSON`)
4. Attempt to build `myFlutterDerivation`. If a `pubspec.lock` needed to be generated, save it and use it in the `buildFlutterApplication` call's `pubspecLockFile` argument.
6. Attempt to build and run `myFlutterDerivation`. If any errors occur, add the required changes to either the `myFlutterDerivation` or a package override.

To ensure that the `depsList` argument does not get forgotten with updates, it could contain the `vendorHash`, which would be validated. Alternatively, it could instead be a `depsListFile` argument, which will get diffed with the output of the `depsList` derivation.

Does anyone have any issues with this?
