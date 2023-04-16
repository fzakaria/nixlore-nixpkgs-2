From: "hannesg" <hannesg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on Raspberry Pi 3 B
Date: Sun, 16 Apr 2023 21:38:41 +0000
Message-ID: <167181.c1510495686@nixpkgs.nixlore.dev>
In-Reply-To: <167181@nixpkgs.nixlore.dev>
References: <167181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167181#issuecomment-1510495686
X-GitHub-Login: hannesg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have swap disabled on the raspberry. I also did check how much memory the command uses using valgrind massif. The maximum memory usage of xslproc was 10.3 mb and I have 700 mb memory available. This is the command I'm using:

```
valgrind --tool=massif --pages-as-heap=yes --massif-out-file=massif.out /nix/store/kmh3q7kjcqh63df5zipwm651mf07zzjf-libxslt-1.1.37-bin/bin/xsltproc --nonet --stringparam serviceDirectories "$serviceDirectories" --stringparam suidHelper "$suidHelper" --stringparam apparmor "$apparmor" conf.xsl system.conf
```

I didn't try reducing the ram available to qemu as I'm only using the binfmt wrapper directly. I have some good doubts that this is related to the memory usage.

Interestingly, when I run the xsltproc in valgrind ... it passes without error :/.
