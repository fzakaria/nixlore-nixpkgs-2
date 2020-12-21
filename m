From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RPCS3 not building
Date: Mon, 21 Dec 2020 16:34:11 +0000
Message-ID: <106955.c749064761@nixpkgs.nixlore.dev>
In-Reply-To: <106955@nixpkgs.nixlore.dev>
References: <106955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106955#issuecomment-749064761
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is expected behaviour. First you can use `sudo nix-channel --list` to check what channel you are on:

```
[pbb@onyx:~]$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-unstable

[pbb@onyx:~]$
```

Now you can check on https://status.nixos.org/ when the channel was last updated. In case of nixos-unstable it was last updated 12 days ago and it's currently stuck because of a failing test:

https://github.com/NixOS/nixpkgs/issues/106858

And the fix is pending with the next staging (mass-rebuild) iteration:

https://github.com/NixOS/nixpkgs/pull/107086


For now I suggest you use only rpcs3 from the latest master commit, which staying on the tested nixos-unstable commit. Soon(tm) the tests will pass again and you can add rpcs3 to your configuration again.
