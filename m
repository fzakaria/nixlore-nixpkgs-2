From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: version in /etc/os-release is verbose
Date: Wed, 16 Mar 2022 17:28:08 +0000
Message-ID: <127654.c1069382368@nixpkgs.nixlore.dev>
In-Reply-To: <127654@nixpkgs.nixlore.dev>
References: <127654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127654#issuecomment-1069382368
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I'm a tad late to the party, but I somehow thought the functionality introduced in 20.05 was intentional and beneficial, too. I think this "bug" was really handy because it was easily distinguishable if a system is up to date by running a single command. I've realized it when I tried to update [this guide](https://dopp.sk/posts/NixOS_channels/).

```
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.49, NixOS, 20.03.2411.30fb4e1e206 (Markhor)`
 - ...
 - channels(root): `"nixos-20.03.2520.add5529b3ee"`
```

By looking at this output, you can tell that the system is lacking behind the channel.

I know I could use `nix-info` in conjunction with `nixos-version` but this simplified so many things (especially debugging) and was really handy that I consider this to be probably first living example of "it's not a bug, it's a feature" :).

Now, I understand there's possibly no way of going back, since this fixes some UX issues, but what about adding a new line to the `nix-info` output, called let's say `os version`, which would display the long name, i.e. output of `nixos-version`?
