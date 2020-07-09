From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/networkd: update options
Date: Thu, 09 Jul 2020 07:51:05 +0000
Message-ID: <91960.rc452029943@nixpkgs.nixlore.dev>
In-Reply-To: <91960.rc451752056@nixpkgs.nixlore.dev>
References: <91960@nixpkgs.nixlore.dev> <91960.rc451752056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91960#discussion_r452029943
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -8,359 +8,730 @@ let
> [...]
> -    (assertOnlyFields [
> -      "AddressAutoconfiguration"  "OnLink"  "Prefix"
> -      "PreferredLifetimeSec" "ValidLifetimeSec"
> -    ])
> -    (assertValueOneOf "AddressAutoconfiguration" boolValues)
> -    (assertValueOneOf "OnLink" boolValues)
> -    (assertMinimum "PreferredLifetimeSec" 0)
> -    (assertMinimum "ValidLifetimeSec" 0)

Because there are more ways to specify time in systemd than a simple integer. See `man systemd.syntax`:

> Time span values encoded in configuration files can be written in various formats. A stand-alone number specifies a time in seconds. If suffixed with a time unit, the unit is honored. A concatenation of multiple values with units is supported, in which case the values are added up. Example: "50" refers to 50 seconds; "2min 200ms" refers to 2 minutes and 200 milliseconds, i.e. 120200 ms. The following time units are understood: "s", "min", "h", "d", "w", "ms", "us". For details see systemd.time(7).

Therefore, this assertions limit the way we can specify the time.
```
nix-repl> "1min" < 0
error: cannot compare a string with an integer
```
