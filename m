From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing vim plugins results in vim not reading the default configuration file
Date: Mon, 13 Jun 2022 14:04:15 +0000
Message-ID: <177375.c1153958598@nixpkgs.nixlore.dev>
In-Reply-To: <177375@nixpkgs.nixlore.dev>
References: <177375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177375#issuecomment-1153958598
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you just want neovim, one can install neovim-unwrapped.

The issue at hand is now the wrapping behaviour is a side-effect of installing plugins:

This yields regular neovim (e.g.: it reads the default configuration):

```
pkgs.neovim
```

But this yields a neovim that does not read the default configuration:

```nix
pkgs.neovim.override {
  configure = {
    packages.plugins = with pkgs.vimPlugins; {
      start = [
        nvim-cmp
      ];
      opt = [ ];
    };
  };
}
```

This is super unintuitive, and I can't imagine this ever being the expected behaviour. Installing a plugin makes neovim stop loading the default configuration file (or **any** configuration file really, since nothing is specified here either).

Perhaps the issue stems from the fact that plugins are specified as part of `configure =`. They are not configuration; they are just directories that are placed in the correct location (see my sample using `$XDG_DATA_DIRS` above).

> wrapRc is exposed at https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/neovim/wrapper.nix so it's possible.

I'm not using home-manager, I'm just writing a flake. I have managed to work around the issue with the example I've provided above.

But please keep in mind that this is the sort of issues which adds a barrier to entry. Getting the default behaviour ("load the usual configuration file, given that no other configuration has been specified anyway") should be **easy**, not require lots of understanding of nix, its internals, and constructing our one's own neovim derivation.
