From: "ryanofsky" <ryanofsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xpra start fails with "parse_vt_settings: Cannot open /dev/tty0 (Permission denied)"
Date: Thu, 10 Mar 2022 04:05:06 +0000
Message-ID: <161975.c1063642281@nixpkgs.nixlore.dev>
In-Reply-To: <161975@nixpkgs.nixlore.dev>
References: <161975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161975#issuecomment-1063642281
X-GitHub-Login: ryanofsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same problem after updating nixpkgs today. I was able to work around it by setting the `XORG_CONFIG_PREFIX` environment variable to be empty instead of unset:

```shell
XORG_CONFIG_PREFIX="" xpra start --start=xterm
```

The problem happens because the default xvfb command line is wrong. Running `xpra --help` shows the xvfb command line trying to set the xpra.org config path with `-config "${XORG_CONFIG_PREFIX}/nix/store/abcdef-xpra-4.3.2/etc/xpra/xorg.conf"` which only works if `XORG_CONFIG_PREFIX` is empty. But by default XORG_CONFIG_PREFIX is not empty, and is actually set to [`XPRA_INSTALL_PREFIX`](https://github.com/Xpra-org/xpra/blob/6cda08dfa9df0b0dedd2120e6190adb24d7e71a4/xpra/x11/vfb_util.py#L169
) which is the nix store path, `/nix/store/abcdef-xpra-4.3.2`

It seems like possible ways of fixing this in nixpkgs are either setting  `XORG_CONFIG_PREFIX` to the empty string, or just making the xvfb command line just append `/etc/xpra/xorg.conf` without the /nix/store part.
