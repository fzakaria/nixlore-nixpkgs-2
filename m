From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Flutter: 2.10.1->3.0.4
Date: Mon, 11 Jul 2022 12:13:24 +0000
Message-ID: <173200.c1180334880@nixpkgs.nixlore.dev>
In-Reply-To: <173200@nixpkgs.nixlore.dev>
References: <173200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173200#issuecomment-1180334880
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so, I've tried to debug and understand the build of fluffychat a bit with flutter 3. It looks like some errors are thrown by flutter, I guess that must be why the build fails and figured that might be due to the flutter upgrade, example:
```
[        ] [   +5 ms] ../tmp.ISCIvIbzVG/.pub-cache/hosted/pub.dartlang.org/flutter_typeahead-3.2.4/lib/src/cupertino_flutter_typeahead.dart:746:9: Error: No named parameter with the name 'maxLengthEnforced'.
[        ] [        ]         maxLengthEnforced: widget.textFieldConfiguration.maxLengthEnforced,
[        ] [        ]         ^^^^^^^^^^^^^^^^^
```
Now when I try and update fluffychat to 1.5.0, I figured I have to first remove the vendorhash so the deps for it get regenerated, but then I get this error:
```
Could not find a file named "pubspec.yaml" in https://github.com/TheOneWithTheBraid/keyboard_shortcuts.git 2906e65ffaa96afbe6c72e8477d4dfcdfd06c2c3.⢿
Running "flutter pub get" in source...                                  
pub get failed (1; Could not find a file named "pubspec.yaml" in https://github.com/TheOneWithTheBraid/keyboard_shortcuts.git 2906e65ffaa96afbe6c72e8477d4dfcdfd06c2c3.)
```
I also found that apparently I don't get the cutom phases (configurePhase/installPhase) that are defined in pkgs/build-support/flutter/default.nix when I do `nix-shell -A fluffychat`, which I've been using for debugging nixpkgs builds up to now. 
Maybe @mkg20001 do you have any tips on how to debug this? 😅
