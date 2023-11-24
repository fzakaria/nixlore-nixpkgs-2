From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] realmd: init
Date: Fri, 24 Nov 2023 23:56:32 +0000
Message-ID: <181145.c1826148263@nixpkgs.nixlore.dev>
In-Reply-To: <181145@nixpkgs.nixlore.dev>
References: <181145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145#issuecomment-1826148263
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

brakenium ***@***.***> writes:

> I'm thinking about installing NixOS on my new laptop that is on order and would like to join it to my
> MS Active Directory domain. Is there anything I can do to help test this? Do you have a Nix config I
> could use to test this in a VM (QEMU/KVM)? Do I need to download your complete fork? It takes really
> long to do that. I'm new to Nix so I might not be the best person to help test, but I'm willing to
> learn

Well, you dont need to download the *entire* fork, something like
```
git clone https://github.com/sohamg/nixpkgs --branch pkg/realmd --depth 2
```

Should finish much faster and only download the necessary bits. For
testing, however, the process isnt quite straightforward: You need to
tell nixos-rebuild to use the previously cloned nixpkgs as the nixpkgs
for the system. I believe this is done with the -A option (dont quote me
on that, flake user here).

That being said, I wont recommend testing on a production/in-use
machine. I am testing in a VM right now, will have more to share
soon. If you want, you can help by testing in a **VM** on your new laptop!

Edit: Done with the -I option to nixos-rebuild (nixos-rebuild switch -I nixpkgs=/path/to/nixpkgs)
