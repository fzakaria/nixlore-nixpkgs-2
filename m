From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] libretro.mame2016: fix build with gnumake-4.3
Date: Fri, 30 Oct 2020 10:01:12 +0000
Message-ID: <102078.c719459237@nixpkgs.nixlore.dev>
In-Reply-To: <102078@nixpkgs.nixlore.dev>
References: <102078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102078#issuecomment-719459237
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-repl> (import ./. { system = "x86_64-darwin"; }).libretro.mame2016
error: nixPackage ‘alsa-lib-1.2.3’ in .../pkgs/os-specific/linux/alsa-lib/default.nix:31 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```

Looks like MAME works on macOS, so we need someone who can run it to correct the dependencies. Our [current MAME derivation](https://github.com/NixOS/nixpkgs/blob/add6a1ef1fd761dd2d1e1b49b5e957c8ce234f12/pkgs/misc/emulators/mame/default.nix#L44-L47) might be of some help.
