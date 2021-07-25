From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Sun, 25 Jul 2021 09:11:11 +0000
Message-ID: <126141.c886171396@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-886171396
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I did some rudimentary testing and while it definitely seems like a bug in chroot stores, ~~it appears to be intermittent? I ran this command:~~

```
nix-build ./nixpkgs -A fira-code --store $(pwd)/foo
```

~~And got the exact same error message. But then at some point after playing with other things that were shockingly working (specifically, using http://localhost as the only substituter after copying the derivation from local to a file://... store), I deleted the chroot store and did a sanity check and ran that command again, and it worked perfectly with https://cache.nixos.org. I'm not sure the exact time that it started working, but it seemed suspiciously close to 5:00am EDT exactly, though that's probably a red herring if I had to guess.~~

EDIT: Nope, I missed the obvious. If the derivation is present on your local store, you don't get the error even if you run `nix-build ./nixpkgs -A fira-code --store $(pwd)/foo` i.e. without attempting to copy from local. Whoops.
