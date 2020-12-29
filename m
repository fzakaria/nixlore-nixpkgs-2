From: "jtacoma" <jtacoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: Add update script; update versions
Date: Tue, 29 Dec 2020 03:17:50 +0000
Message-ID: <105311.c751931837@nixpkgs.nixlore.dev>
In-Reply-To: <105311@nixpkgs.nixlore.dev>
References: <105311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105311#issuecomment-751931837
X-GitHub-Login: jtacoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That ofborg failure looks like a conflict with #99920 which added these lines to pkgs/development/compilers/flutter/default.nix:

```
  dart_stable = dart.override { version = "2.10.0"; };
  dart_beta = dart.override { version = "2.10.0"; };
  dart_dev = dart.override { version = "2.11.0-161.0.dev"; };
```

* Fix A: keep the dart/default.nix interface simple, and marry it to flutter/default.nix. Replace those lines in flutter/default.nix with the following (or something similar). Flutter and Dart derivations will probably have to be upgraded in lock-step. Each version of Flutter pins a version of Dart, so there are problems if they get out of sync. I'm not sure it has to be an exact match though.

  ```
    dart_stable = dart.override { version = "stable"; };
    dart_beta = dart.override { version = "beta"; };
    dart_dev = dart.override { version = "dev"; };
  ```

* Fix B: allow the caller (the Flutter derivation) to override sources, decoupling the Dart derivation so that it can be updated independently. Flutter could even use the same script, modified/extended, given a set of Flutter-Dart version pairs. You can get those versions with something like this:

  ```
  git clone https://github.com/flutter/flutter &&
  cd flutter &&
  for channel in stable beta dev ; do
    ./bin/flutter channel $channel
    git clean -xdf && ./bin/flutter ugprade 2>&1 | tee ../$channel.upgrade.log
  done
  ```

  Within the past few days, the results were:

  * Flutter stable 1.22.5 -> Dart stable 2.10.4
  * Flutter beta 1.25.0-8.1.pre -> Dart beta 2.12.0-133.2.beta
  * Flutter dev 1.26.0-1.0.pre ->  Dart dev 2.12.0-141.0.dev

I can send a pull request to your pull request if that'd help? I've got time this week.
