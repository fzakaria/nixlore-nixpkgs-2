From: "maxdeviant" <maxdeviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft client no longer works on NixOS
Date: Tue, 12 Jul 2022 04:22:25 +0000
Message-ID: <179323.c1181297428@nixpkgs.nixlore.dev>
In-Reply-To: <179323@nixpkgs.nixlore.dev>
References: <179323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179323#issuecomment-1181297428
X-GitHub-Login: maxdeviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still no luck trying to figure out the `.tar.gz` download for `2.2.12148`.

I ended up booting up Ubuntu in a VM and running the Minecraft launcher bootstrapper while sniffing the traffic with Wireshark to see what it's pulling.

I'm still sorting through the packets, but I did find this URL that looked interesting:

```
https://launcher.mojang.com/v1/objects/f533ed14b767037315fde231ffa217f232a72615/minecraft-launcher
```

If you download it you get an LZMA compressed file:

```
λ file minecraft-launcher
minecraft-launcher: LZMA compressed data, streamed
```
