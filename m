From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to enable `btqca` linux kernel driver module
Date: Wed, 02 Dec 2020 19:38:51 +0000
Message-ID: <105720.c737451140@nixpkgs.nixlore.dev>
In-Reply-To: <105720@nixpkgs.nixlore.dev>
References: <105720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105720#issuecomment-737451140
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, updating the `extraConfig` field to the following seems to be progressing a lot further!

```nix
      extraConfig = ''
        BT_QCA m
        BT_HCIUART m
        BT_HCIUART_QCA y
      '';
```

The reason I tried this is that I noticed that [this user's dmesg output](https://github.com/NixOS/nixos-hardware/pull/207#issuecomment-727860836) also mentioned HCI UART. After scrolling through the bluetooth sections of the Arch and Debian kernel config files, I also noticed the `CONFIG_BT_HCIUART` fields.

This leads me to assume that `BT_QCA` goes unused unless `BT_HCIUART_QCA` is *also* enabled, and this is what the kernel build error meant by `error: unused option: BT_QCA`.

I haven't finished the build yet, but I'll re-open and report back if it fails again in a related manner. All seems smooth so far though.
