From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation of freetype fails
Date: Tue, 08 Mar 2022 16:28:59 +0000
Message-ID: <160323.c1061965015@nixpkgs.nixlore.dev>
In-Reply-To: <160323@nixpkgs.nixlore.dev>
References: <160323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160323#issuecomment-1061965015
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`freetype-config` is most likely a script or binary which prints configuration info for autotols/pkg-config. It goes into nativeBuildInputs like pkg-config.

```ShellSession
$ nix-build test.nix -A tar
error: the expression selected by the selection path 'tar' should be a set but is a function
```

> pkg-config is for some reason using the cross-compiled one instead of the Linux (build machine) one. I found a related issue here: https://github.com/NixOS/nixpkgs/issues/49526 I'm guessing things can be done to improve freetype's use of pkg-config when cross-compiled. But I don't exactly understand what freetype-config does to begin with 😅

Sounds like it, so you want to use callPackage.
