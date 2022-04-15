From: "SemMulder" <SemMulder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.clion: `$LD_LIBRARY_PATH` leaks into projects as path to search libraries to link
Date: Fri, 15 Apr 2022 08:15:16 +0000
Message-ID: <141593.c1099953082@nixpkgs.nixlore.dev>
In-Reply-To: <141593@nixpkgs.nixlore.dev>
References: <141593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141593#issuecomment-1099953082
X-GitHub-Login: SemMulder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following seems to work:
```
{ pkgs
, lib
, jetbrains
, autoPatchelfHook
, stdenv
, libsecret
, e2fsprogs
, libnotify
, linux-pam
, audit
}:
jetbrains.pycharm-professional.overrideAttrs (attrs: {
  nativeBuildInputs = (attrs.nativeBuildInputs or [ ]) ++ [ autoPatchelfHook ];

  buildInputs = (attrs.buildInputs or [ ]) ++ [
    stdenv.cc.cc.lib
    libsecret
    e2fsprogs
    libnotify
    linux-pam
    audit
  ];

  # NOTE(Sem Mulder): Hacky way to disable LD_LIBRARY_PATH.
  installPhase = lib.replaceStrings [ "LD_LIBRARY_PATH" ] [ "WRONG_LD_LIBRARY_PATH" ] attrs.installPhase;
})
```

I'll try to prepare a PR in the coming days.

EDIT: It even discovered some missing dependencies `linux-pam` and `audit`.
