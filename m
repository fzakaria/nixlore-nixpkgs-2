From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot override systemd user units in NixOS
Date: Fri, 14 May 2021 17:58:24 +0000
Message-ID: <122870.c841408835@nixpkgs.nixlore.dev>
In-Reply-To: <122870@nixpkgs.nixlore.dev>
References: <122870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122870#issuecomment-841408835
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I realized that this issue was just a packaging problem. I was installing the systemd unit to `share/systemd/user` instead of `lib/systemd/user`. When installed to `lib/systemd/user`, the setup hook still moves it `systemd/systemd/user`, but a symlink is left in place which gets picked up by the `generateUnits` script.

With that fix, my user unit is now getting correctly overridden:
```
     Loaded: loaded (/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-replay-sorcery-0.5.0/share/systemd/user/replay-sorcery.service; enabled; vendor preset: enabled)
    Drop-In: /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-user-units/replay-sorcery.service.d
             └─overrides.conf
```
