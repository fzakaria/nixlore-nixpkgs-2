From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Fri, 21 Oct 2022 23:56:31 +0000
Message-ID: <123725.c1287542754@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1287542754
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also the [`krnbt` device tree parameter](https://github.com/raspberrypi/firmware/blob/c18d9a5/boot/overlays/README#L216-L218):

```
        krnbt                   Set to "on" to enable autoprobing of Bluetooth
                                driver without need of hciattach/btattach
                                (default "off")
```

I read that `krnbt` is the preferred approach, but I can't recall where I read that. It's certainly simpler, when it works.

Thing is, I haven't been able to get `btattach` to work either. To summarize, these are the results I'm seeing:

- NixOS with default kernel: **works**
- NixOS with Raspberry Pi kernel: **broken!**
- Raspberry Pi OS with Raspberry Pi kernel: **works**
