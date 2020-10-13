From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: add support for pam_gnupg
Date: Tue, 13 Oct 2020 17:22:17 +0000
Message-ID: <97726.c707892728@nixpkgs.nixlore.dev>
In-Reply-To: <97726@nixpkgs.nixlore.dev>
References: <97726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97726#issuecomment-707892728
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I couldn't get this work for me :/. I used your configuration except the i3login stuff and manually edited my `~/.gpg-agent.conf`:

```
pinentry-program /home/doron/.bin/pinentry

allow-loopback-pinentry

enable-ssh-support
# no-allow-external-cache
max-cache-ttl = 168000
allow-preset-passphrase

default-cache-ttl 7200
```

I "enable" `gpg-agent` via:

```nix
    programs.gnupg = {
      agent = {
        enable = true;
        enableBrowserSocket = true;
        enableExtraSocket = true;
        pinentryFlavor = null;
        enableSSHSupport = false;
      };
      dirmngr.enable = true;
    };
```

I'm using Gnome & GDM.
