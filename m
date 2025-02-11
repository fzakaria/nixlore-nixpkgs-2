From: "xbwwj" <xbwwj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: c++ not working in mkShell with spaces in paths
Date: Tue, 11 Feb 2025 15:14:09 +0000
Message-ID: <177952.c2651119400@nixpkgs.nixlore.dev>
In-Reply-To: <177952@nixpkgs.nixlore.dev>
References: <177952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177952#issuecomment-2651119400
X-GitHub-Login: xbwwj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stereomato 
I have just found a user-side workaround.

As the rpath is simply prefixed with `-rpath $out/lib`,

https://github.com/NixOS/nixpkgs/blob/b4744ad4dac6759775c19367afd19ceb6a0a6e49/pkgs/stdenv/generic/setup.sh#L510-L514

You can revert this rpath setting by either

1. running this manually after `nix develop`.

```bash
export NIX_LDFLAGS="${NIX_LDFLAGS/-rpath $out\/lib /}"  # the bash substitution
```

2. or automate this with `shellHook`:

```nix
pkgs.mkShell {
  buildInputs = [ sqlite ];
  shellHook = ''
    export NIX_LDFLAGS="''${NIX_LDFLAGS/-rpath $out\/lib /}"
  ''
};
```

---

But I think the ultimate solution is to add an option to disable rpath setting in dev shells, see #173025
