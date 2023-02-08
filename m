From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] qtcreator: 5.0.3 -> 9.0.1
Date: Wed, 08 Feb 2023 10:57:35 +0000
Message-ID: <189504.c1422408333@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504#issuecomment-1422408333
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've switched back to a more traditional distribution.

yepp, simpler for development

> cmake not finding xkb when depending on QtGui private

just add

```nix
{
  buildInputs = [
    libxkbcommon
  ];
```

but in theory it should work with

```nix
{
  buildInputs = [
    qt6.qtbase
  ];
```

because

https://github.com/NixOS/nixpkgs/blob/7a033d6395a500f53c03b808855d33a9aafc894b/pkgs/development/libraries/qt-6/modules/qtbase.nix#L155

```nix
{
  propagatedBuildInputs = [
    # ...
  ] ++ lib.optionals systemdSupport [
    systemd
  ] ++ lib.optionals stdenv.isLinux [
    # ...
    libxkbcommon
```
