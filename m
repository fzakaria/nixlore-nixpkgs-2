From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver fails to communicate with Spotify on Raspberry Pi 4
Date: Wed, 13 Jan 2021 11:54:25 +0000
Message-ID: <109270.c759400596@nixpkgs.nixlore.dev>
In-Reply-To: <109270@nixpkgs.nixlore.dev>
References: <109270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109270#issuecomment-759400596
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While looking for explanations for this error, I found [this forum post](https://www.raspberrypi.org/forums/viewtopic.php?p=498535#p498535), stating that most likely, a missing program interpreter might be the culprit.

And indeed:

```
[nix-shell:~/source/nix/nixpkgs]$ readelf -a /var/lib/slimserver/cache/InstalledPlugins/Plugins/Spotty/Bin/aarch64-linux/spotty | fgrep -i requesting
      [Requesting program interpreter: /lib/ld-linux-aarch64.so.1]

[nix-shell:~/source/nix/nixpkgs]$ readelf -a "$(which ls)" | fgrep -i requesting
      [Requesting program interpreter: /nix/store/4pc5akylpxdi0azn6mcqcg0qaj4wz88r-glibc-2.32-10/lib/ld-linux-aarch64.so.1]
```

At the same time, the helper binary for i386 doesn't seem to contain such a path (i.e. there's no output):
```
[nix-shell:~]$ readelf -a /var/lib/slimserver/cache/InstalledPlugins/Plugins/Spotty/Bin/i386-linux/spotty | fgrep -i requesting

[nix-shell:~]$ 
```

I'm not sure how to proceed from here, though. Is there a way to set up an environment so that binaries that weren't built through Nix itself can still run? Patching them in a nix derivation would seem complicated to me, since they are shipped by the Spotify plugin and not through the slimserver package itself...
