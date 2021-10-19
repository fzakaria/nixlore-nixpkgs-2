From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Tue, 19 Oct 2021 11:38:02 +0000
Message-ID: <141883.rc731771500@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc731594435@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc731594435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r731771500
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -181,6 +181,10 @@ stdenv.mkDerivation {
>      done
>    '';
>  
> +  preBuild = ''
> +    echo 'note: the build is silent. please wait'

[ninja](https://github.com/ninja-build/ninja/blob/master/src/line_printer.cc) is using `\r` for pretty output

```cc
LinePrinter::LinePrinter() : have_blank_line_(true), console_locked_(false) {
  const char* term = getenv("TERM");
#ifndef _WIN32
  smart_terminal_ = isatty(1) && term && string(term) != "dumb";
```

```cc
  if (smart_terminal_) {
    printf("\r");  // Print over previous line, if any.
```

so the fix is as simple as

```
  preBuild = ''
    export TERM=dumb # disable ninja line-clearing
  '';
```
