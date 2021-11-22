From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orchis-theme: 2021-06-25 -> 2021-12-13
Date: Mon, 22 Nov 2021 18:21:23 +0000
Message-ID: <141992.c975798516@nixpkgs.nixlore.dev>
In-Reply-To: <141992@nixpkgs.nixlore.dev>
References: <141992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141992#issuecomment-975798516
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_It seems my comment in my previous review somehow disappeared. I am repeating it below._

In your assert, the check is wrong. You are checking if there is any valid tweak in the tweaks list:
```nix
assert lib.assertMsg (builtins.any (x: builtins.elem x tweaks) [ "solid" "compact" "black" "primary" ])
  "You entered a wrong tweak! Valid tweaks are: solid, compact, black, primary.";
```

What you need to do is check if all tweaks in the tweaks list are a valid tweak. Something like:
```nix
assert lib.assertMsg (builtins.all (x: builtins.elem x [ "solid" "compact" "black" "primary" ]) tweaks)
  "You entered a wrong tweak! Valid tweaks are: solid, compact, black, primary.";
```

Or even with the following assert, which is more precises:
```nix
let
  validTweaks = [ "solid" "compact" "black" "primary" ];
  unknownTweaks = lib.subtractLists validTweaks tweaks;
in
assert lib.assertMsg (unknownTweaks == []) ''
  You entered wrong tweaks: ${toString unknownTweaks}
  Valid tweaks are: ${toString validTweaks}
  '';
```
