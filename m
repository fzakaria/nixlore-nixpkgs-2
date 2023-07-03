From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd overrideStrategy clobbers $PATH
Date: Mon, 03 Jul 2023 11:42:06 +0000
Message-ID: <219013.c1618048457@nixpkgs.nixlore.dev>
In-Reply-To: <219013@nixpkgs.nixlore.dev>
References: <219013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219013#issuecomment-1618048457
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we should avoid setting path per default in case of a dropin.

What about the following scenario:

```
{ config, pkgs, ... }: {
  systemd.packages = [ pkgs.foo ]; # provides upstream foo.service

  systemd.services."foo@bar" = {
    overrideStrategy = "asDropin";
    # anything else you want here
  };
}
```

In this scenario the `foo@bar` service won't have access to `coreutils` in its `PATH` which may or may not be an issue.

Maybe it is assumed that upstream templated units already have everything they need? Is this acceptable to everyone as long as release notes are added to document this (potentially breaking) change?

Anything I'm missing?

🤔
