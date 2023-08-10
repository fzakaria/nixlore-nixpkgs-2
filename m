From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: fix platforms
Date: Thu, 10 Aug 2023 20:45:40 +0000
Message-ID: <248380.r1572662411@nixpkgs.nixlore.dev>
In-Reply-To: <248380@nixpkgs.nixlore.dev>
References: <248380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248380#pullrequestreview-1572662411
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I checked the src it downloads, and that gives me a
```
DaVinci_Resolve_18.1.4_Linux.run: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, BuildID[sha1]=81a9e18c5d1f0621a1e8aa77cd2f5d0f37dffd2e, stripped
```

Extracting it with appimage-run also seems to confirm that there are no non-x86_64 binaries inside the appimage either.

And since the there is only one outputHash defined, there's no way the User-Agent can change what is downloaded. (even if it does include `stdenv.targetPlatform.linuxArch`)

Reviewed-by: D4ndellion <D4ndellion@users.noreply.github.com>
