From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: Nushell configuration
Date: Thu, 06 Feb 2025 09:56:45 +0000
Message-ID: <193880.c2639344679@nixpkgs.nixlore.dev>
In-Reply-To: <193880@nixpkgs.nixlore.dev>
References: <193880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193880#issuecomment-2639344679
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every file that nushell loads automatically is either from the user's `$XDG_CONFIG_HOME`/`$XDG_DATA_HOME`, or from vendor directories `$XDG_DATA_DIRS/nushell/vendor/autoload`, which includes the user's profile. As such there are no files that nushell will automatically load that can't be provided by home-manager. Really all NixOS can do that home-manager can't is link the vendor path for system packages and add it to `/etc/shells`.

Beyond that and any module specific vendor scripts, NixOS could have nushell versions of general shell initialisation with checking `$nu.is-login` to perform initialisation tasks without needing to write to each user's home directory.

Essentially, without trying to do (surprisingly late) shell initialisation, the entire nushell module would probably just look something like

```nix
options = { ... };
config = {
  environment.pathsToLink = [ "/share/nushell/vendor" ];
  environment.shells = [
    "/run/current-system/sw/bin/nu"
    (lib.getExe cfg.package)
  ];
};
```
