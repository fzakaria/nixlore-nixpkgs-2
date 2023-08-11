From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtwebengine: link to pulseaudio
Date: Fri, 11 Aug 2023 10:55:38 +0000
Message-ID: <247726.rc1291200573@nixpkgs.nixlore.dev>
In-Reply-To: <247726.rc1291110400@nixpkgs.nixlore.dev>
References: <247726@nixpkgs.nixlore.dev> <247726.rc1291110400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247726#discussion_r1291200573
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -174,6 +174,8 @@ let
>        ./qtwebengine-darwin-no-platform-check.patch
>        ./qtwebengine-mac-dont-set-dsymutil-path.patch
>        ./qtwebengine-darwin-checks.patch
> +    ] ++ lib.optionals stdenv.isLinux [

Actually it is possible to enable it unconditionally everywhere, as it's usage is guarded by the `use_pulseaudio` flag which itself is autodetected during build time on both versions.

```
  if (use_pulseaudio) {
    defines += [ "USE_PULSEAUDIO" ]
    if (!link_pulseaudio) {
      defines += [ "DLOPEN_PULSEAUDIO" ]
    }
  }
```
