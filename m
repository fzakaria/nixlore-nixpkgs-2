From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome language & locale settings are not applied
Date: Fri, 20 May 2022 00:51:03 +0000
Message-ID: <166913.c1132335036@nixpkgs.nixlore.dev>
In-Reply-To: <166913@nixpkgs.nixlore.dev>
References: <166913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166913#issuecomment-1132335036
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME Settings [uses systemd-localed](https://discourse.gnome.org/t/is-it-possible-to-easily-create-a-custom-system-format-if-not-such-a-feature-would-be-a-great-addition/6739/2) to change locale but that does not work on NixOS, since `/etc/locale.conf` is already [managed by the NixOS module](https://github.com/NixOS/nixpkgs/blob/35de448c4530c562bfd0d1c2a2d0bf76d1d4e468/nixos/modules/config/i18n.nix#L89-L94):

```ShellSession
$ localectl set-locale LANG=en_UK.UTF-8
Failed to issue method call: Changing system settings via systemd is not supported on NixOS.
```

Additionally, changing the language in Control Center successfully sets the language for your user in AccountsService but I have no idea if anything actually uses that:

```ShellSession
$ gdbus call --system -d org.freedesktop.Accounts -o /org/freedesktop/Accounts/User1000 -m org.freedesktop.Accounts.User.SetLanguage "'en_UK.UTF-8'"
()
$ sudo cat /var/lib/AccountsService/users/jtojnar
[User]
Language=en_UK.UTF-8
…
```

We probably need to remove all the panels that are not supported, or replace them with instructions how to do those things declaratively.
