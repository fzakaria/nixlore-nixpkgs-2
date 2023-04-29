From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: rename & expose builders
Date: Sat, 29 Apr 2023 08:44:23 +0000
Message-ID: <228467.c1528720650@nixpkgs.nixlore.dev>
In-Reply-To: <228467@nixpkgs.nixlore.dev>
References: <228467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228467#issuecomment-1528720650
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we just move everything in passthru there?

In my opinion:

- `dart` makes sense in `flutter.nix` as it is used in the build process anyway
- `sdk` makes sense in `flutter.nix` as other hierarchical attributes like it are in files other than `default.nix`, such as the wrapper's `unwrapped`
- `buildFlutterApplication` might be more appropriate in `default.nix`, using the `mkFlutter` and `wrapFlutter` functions
