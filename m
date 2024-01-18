From: "andrew222651" <andrew222651@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xonsh adds unwanted entries to PATH
Date: Thu, 18 Jan 2024 23:15:34 +0000
Message-ID: <248978.c1899367575@nixpkgs.nixlore.dev>
In-Reply-To: <248978@nixpkgs.nixlore.dev>
References: <248978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248978#issuecomment-1899367575
X-GitHub-Login: andrew222651
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the recommended way to do this is to add an override to xonsh.
> 
> ```
>       (pkgs.xonsh.override {
>         extraPackages = pypkgs: ps: [ ps.requests ];
>       })
> ```
> 
> See #240246

That's a help but if I launch a nested xonsh by running `xonsh -i` in xonsh, the extra packages are gone.

I've removed these unwanted `PATH` entries by doing, e.g. in `configuration.nix`:
```nix
programs.xonsh.enable = true;
programs.xonsh.package = pkgs.xonsh.override {
  xonsh-unwrapped = pkgs.xonsh-unwrapped.overridePythonAttrs (
    old: {dontWrapPythonPrograms = true;}
  );
};
```
Everything works fine so far.
