From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireplumber
Date: Sat, 07 Aug 2021 12:05:04 +0000
Message-ID: <106128.c894646140@nixpkgs.nixlore.dev>
In-Reply-To: <106128@nixpkgs.nixlore.dev>
References: <106128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106128#issuecomment-894646140
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have something that works [here](https://github.com/jakobrs/nur-packages/blob/master/pkgs/wireplumber/default.nix). I have a few notes:

- By default, it will use `$out/etc/wireplumber` as its "config dir", `$out/share/wireplumber` as its "data dir" and `$out/lib/wireplumber-0.4` as its "module dir". These can be overridden using the `WIREPLUMBER_CONFIG_DIR`, `WIREPLUMBER_DATA_DIR` and `WIREPLUMBER_MODULE_DIR` environment variables. I think we can leave the defaults as-is, and override these variables in the systemd unit. This would allow one to run `./result/bin/wireplumber` without setting anything up and have it use the default configuration.
- `/etc/wireplumber` contains four `.conf` files, but these are separate example configurations (they don't depend on each other)
- List of environment variables that change the behaviour of WirePlumber
  - `WIREPLUMBER_DEBUG` (debug level, default is `2` and can be changed in the configuration file)
  - `WIREPLUMBER_NO_PW_LOG` (Don't replace PipeWire's logging system with WirePlumber's (I think))
  - `WIREPLUMBER_MODULE_DIR` (sets module directory, used for searching for modules)
  - `WIREPLUMBER_CONFIG_DIR` (sets config directory, used for loading configuration files *and* scripts (in `scripts` subdirectory)
  - `WIREPLUMBER_DATA_DIR` (sets data directory, also used for finding scripts (in `scripts` subdirectory) (if `$WIREPLUMBER_CONFIG_DIR/scripts` didn't contain the file), but nothing else.
  - `WPIPC_DEBUG` (wpipc debug level)
    - I'm guessing wpipc is a wireplumber inter-process communication thing
  - wpipc sets a variable called `runtime_dir` to the first one of these that exists:
    - `PIPEWIRE_RUNTIME_DIR`
    - `XDG_RUNTIME_DIR`
    - `HOME`
    - `USERPROFILE`
    - There's a fifth case that I don't understand but it looks like it's reading the runtime directory from a socket

I can create a pull request if someone else wants to be the maintainer.
