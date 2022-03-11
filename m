From: "tylerlevine" <tylerlevine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg 2.3.x update broke smartcard (Yubikey) support on Darwin
Date: Fri, 11 Mar 2022 06:06:17 +0000
Message-ID: <155629.c1064803257@nixpkgs.nixlore.dev>
In-Reply-To: <155629@nixpkgs.nixlore.dev>
References: <155629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155629#issuecomment-1064803257
X-GitHub-Login: tylerlevine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue for me with gpg 2.3.3.

The `disable-ccid` line in `scdaemon.conf` workaround does work for me to get `gpg` working, but it breaks `ykman` commands (eg, `ykman info`).

I added this snippet to remove the `scdaemon.conf` file and reload `gpg-agent` before `ykman` invocations and put it back after. If there's more contents in `scdaemon.conf` it will not get recreated, so be wary of that if this snippet is used.

It feels very hacky but I couldn't find a better way to get both `gpg` and `ykman` working at the same time.

```
  programs.zsh = {
    enable = true;

    # hack to avoid issues with gpg 2.3 needing CCID driver disabled for gpg,
    # but needing it enabled to use ykman
    initExtra = ''
      function ykman() {
        local SCDAEMON_CONF="$HOME/.gnupg/scdaemon.conf"
        [[ -e "$SCDAEMON_CONF" ]] && rm "$SCDAEMON_CONF" && pkill gpg-agent
        command ykman $*
        [[ ! -e "$SCDAEMON_CONF" ]] && echo "disable-ccid" > "$SCDAEMON_CONF" && pkill gpg-agent
      }
    '';
  };
```
