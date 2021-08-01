From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable/unstable-small boot tests blocked due to alsa-firmware failing `nix verify`
Date: Sun, 01 Aug 2021 09:15:42 +0000
Message-ID: <132286.c890482632@nixpkgs.nixlore.dev>
In-Reply-To: <132286@nixpkgs.nixlore.dev>
References: <132286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132286#issuecomment-890482632
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah, looking at the alsa-firmware sources these files do seem to just be static files, so the build being truely reproducable seems unlikely. The correct sizes are:
```
.rw-r--r-- 71 jamie 14 Nov  2019 us122.prepad
.rw-r--r-- 70 jamie 14 Nov  2019 us224.prepad
.rw-r--r-- 72 jamie 14 Nov  2019 us428.prepad
```

So cache.nix.org is correct and the VM is incorrect. I assume the VM is getting it from the iso file it's booting? Will check that next.

Cosmic rays? :3
