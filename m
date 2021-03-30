From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: fix Qt version number in cmake
Date: Tue, 30 Mar 2021 16:41:30 +0000
Message-ID: <118084.rc604262070@nixpkgs.nixlore.dev>
In-Reply-To: <118084.patch.97904f8424cc@nixpkgs.nixlore.dev>
References: <118084@nixpkgs.nixlore.dev> <118084.patch.97904f8424cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118084#discussion_r604262070
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -230,6 +230,9 @@ qtModule {
>      [Paths]
>      Prefix = ..
>      EOF
> +  '' + lib.optionalString (lib.versionAtLeast qtCompatVersion "5.15") ''

```suggestion
  '' + lib.optionalString (lib.majorMinor qtCompatVersion == "5.15") ''
```
