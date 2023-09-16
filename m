From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trace: warning: mdadm: Neither MAILADDR nor PROGRAM has been set. This will cause the `mdmon` service to crash.
Date: Sat, 16 Sep 2023 08:55:03 +0000
Message-ID: <254807.c1722181128@nixpkgs.nixlore.dev>
In-Reply-To: <254807@nixpkgs.nixlore.dev>
References: <254807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254807#issuecomment-1722181128
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if the Nix language has something like an "only set this option if it's an understood/defined option" function

@pmarreck it's possible, but it's not very pretty. You'd need to inspect the `options` argument that's passed to your module to see if the option is there, something like 

```nix
{ options, config, ... }: {
  config.boot.${if options.boot ? swraid then "swraid" else null} = ...;
}
```

Where we rely on the fact that if the attribute name is null, nix ignores it (as documented in the manual).
