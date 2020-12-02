From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Wed, 02 Dec 2020 05:21:55 +0000
Message-ID: <101071.c736997982@nixpkgs.nixlore.dev>
In-Reply-To: <101071@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#issuecomment-736997982
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way, _where_ is this PR using IFD? I'm not seeing it...

@edolstra you're on it, it is now this very one, in its first commit reverting the revert done by https://github.com/NixOS/nixpkgs/commit/420f89ceb267b461eed5d025b6c3c0e57703cc5c.

`apparmorRulesFromClosure` is defined in [pkgs/os-specific/linux/apparmor/default.nix](https://github.com/NixOS/nixpkgs/pull/101071/commits/4f311528958b9296fa303c501d21ad961a0444c2#diff-ebea69c8f7f6a46da1809b617d4214ebfaccd6ff9b30ab0cbfb444105973ba59R278-R305).
And currently used in Nixpkgs to generate a new `apparmor` output for [inetutils](https://github.com/NixOS/nixpkgs/pull/101071/commits/4f311528958b9296fa303c501d21ad961a0444c2#diff-729ed11f4fe851cb6ef34b1783b6b6027114311f910723ce5d4006930a4afb03R48-R63) and [iputils](https://github.com/NixOS/nixpkgs/pull/101071/commits/4f311528958b9296fa303c501d21ad961a0444c2#diff-ae4961273d9cde86be850ebc01f88069e8ff078b60c79f5590f8e7fe655217d3R50-R68) where only a subset of the `buildInputs` of those packages are given to `closureInfo`.

In [nixos/modules/security/apparmor/profiles.nix](https://github.com/NixOS/nixpkgs/pull/101071/commits/4f311528958b9296fa303c501d21ad961a0444c2#diff-10332acc1b0ccbb38f1d647f747487a4e7eb3e70ac408ca39634e2c9825d8213) those `apparmor` outputs are included iff `security.apparmor` and the `bin.ping` profile are enabled:
```
config.security.apparmor.policies."bin.ping".profile = lib.mkIf apparmor.policies."bin.ping".enable ''
  include "${pkgs.iputils.apparmor}/bin.ping"
  include "${pkgs.inetutils.apparmor}/bin.ping"
'';
}
```

`apparmorRulesFromClosure` is also directly used in NixOS for:
- [security.apparmor.policies."bin.transmission-daemon".profile](https://github.com/NixOS/nixpkgs/pull/101071/commits/4f311528958b9296fa303c501d21ad961a0444c2#diff-4c85e2362ce5f3853f62aa5b8b0d3ab9b46e449505274cfffed671124e94edaeR367-R369) but it would be [more correct](https://github.com/NixOS/nixpkgs/pull/93457#issuecomment-705606683) to be in `pkgs.transmission-daemon.apparmor`, and I should change that.
- [security.apparmor.includes."nixos/security.wrappers"](https://github.com/NixOS/nixpkgs/pull/101071/commits/4f311528958b9296fa303c501d21ad961a0444c2#diff-34fec612f75768c480ca1cbc6979c70710df345a951713c9291894ae8fa17b07R182-R189), because `security.wrappers` only makes sense in NixOS.
