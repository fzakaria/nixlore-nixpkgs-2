From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter.buildFlutterApplication is limited to linux building.
Date: Tue, 12 Sep 2023 22:27:09 +0000
Message-ID: <254830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254830
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to build the web version of FluffyChat.
Currently, `flutter.builFlutterApplication` is designed to handle the linux target, not the web target.
So I needed to override the `buildPhase`, `installPhase` and `postFixup` of `buildFlutterApplication`, but it's actually not possible because the user-declared arguments are overridden by the default ones (see [here](https://github.com/NixOS/nixpkgs/blob/b9ab9a9/pkgs/build-support/flutter/default.nix#L61)).
I'd like to make the contrary.
Instead of this
```nix
(finalAttrs: args // { ... })
```
Do this
```nix
(finalAttrs: { ... } // args)
```
It would allow customizing every part when needed.
Is there any downside I didn't think of ? Is there an easier way to go?
Thanks a lot!

Flutter maintainers: @babariviere @ericdallo @FlafyDev @gilice @hacker1024

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254830
