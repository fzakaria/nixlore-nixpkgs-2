From: "pedrovelho" <pedrovelho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sound often muted on gnome+pipewire
Date: Mon, 30 Jan 2023 09:27:03 +0000
Message-ID: <209155.c1408256686@nixpkgs.nixlore.dev>
In-Reply-To: <209155@nixpkgs.nixlore.dev>
References: <209155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209155#issuecomment-1408256686
X-GitHub-Login: pedrovelho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here, but it is also the same issue with pulse when disabling pipewire. It happens with wireplumber and pipewire-media-session. Restarting pipewire services is a valid workaround for me, I use:

```bash
systemctl --user restart pipewire{,-pulse}.{socket,service}
```

The status of pipewire services show one suspected ALSA error:

```bash
systemctl --user restart pipewire{,-pulse}.{socket,service}
...
Jan 30 10:05:20 pipewire[****]: default: can't setup properties: No such file or directory
Jan 30 10:05:20 pipewire[****]: default: can't setup properties: No such file or directory
Jan 30 10:05:20 pipewire[****]: jack-device 0x5582e162bc38: can't open client: Input/output error
Jan 30 10:05:20 pipewire[*]: ALSA lib parser.c:1194:(parse_sequence) error: sequence command 'devdisall' is ignored
Jan 30 10:13:35 systemd[*]: pipewire.service: Current command vanished from the unit file, execution of the command list won't be resumed.
...
```

I searched for this ALSA lib error and it has been fixed on version 1.2.8, i am on 1.2.7:
https://github.com/alsa-project/alsa-ucm-conf/commit/c802ca0b7d8186413b728382f8310359afa6a144

I am on kernel 5.15.85 and alsa-ucm-conf 1.2.7. I have a lenovo thinkpad X1 extreme gen 3.

If I manage to get these updated I will report back here.
