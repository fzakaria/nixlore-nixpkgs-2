From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heroic: 2.2.6 -> 2.4.0
Date: Sat, 02 Jul 2022 07:28:35 +0000
Message-ID: <179608.c1172852986@nixpkgs.nixlore.dev>
In-Reply-To: <179608@nixpkgs.nixlore.dev>
References: <179608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179608#issuecomment-1172852986
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building and running this (on NixOS) and after opening the GUI, I see this:

![grafik](https://user-images.githubusercontent.com/178496/176990909-ea57c998-b103-40d1-a898-c16d62bf7c14.png)

The log says:

```
(09:19:28) INFO:    [DXVKInstaller]:   Updating vkd3d to: vkd3d-proton-2.6
(09:19:28) INFO:    [DXVKInstaller]:   Updating dxvk to: dxvk-1.10.1
(09:19:28) INFO:    [Backend]:         Downloaded Winetricks
(09:19:29) INFO:    [DXVKInstaller]:   downloaded vkd3d
(09:19:29) INFO:    [DXVKInstaller]:   extracting vkd3d
(09:19:29) ERROR:   [DXVKInstaller]:   Extraction of vkd3d failed with: Error: Command failed: tar -I zstd -xvf /home/philipp/.config/heroic/tools/vkd3d/vkd3d-proton-2.6.tar.zst -C /home/philipp/.config/heroic/tools/vkd3d
zstd: symbol lookup error: /usr/lib/libc.so.6: undefined symbol: _dl_audit_symbind_alt, version GLIBC_PRIVATE
tar: Child returned status 127
tar: Error is not recoverable: exiting now

(09:19:30) INFO:    [DXVKInstaller]:   downloaded dxvk
(09:19:30) INFO:    [DXVKInstaller]:   extracting dxvk
(09:19:30) INFO:    [DXVKInstaller]:   extracting dxvk updated!
```

I can click it away, but it happens on every startup of heroic. Seems there are some hard-coded paths to `/usr/lib`?

I then tried logging into my Epic account and got a browser window containing some JSON. Pressing "Reload" brings me to the start page where I'm logged in now.

I tried installing a game from the Epic store (Absolute Drift), which worked fine. Playing didn't work, though: 

```
(09:26:33) ERROR:   [Backend]:         TypeError - Cannot read properties of undefined (reading 'bin')
```

I think Nix-wise, the PR looks fine, and the application _does_ start, so we might as well merge it. But Heroic does seem pretty unstable right now.
