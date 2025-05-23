From: "jecaro" <jecaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager pulls in gtk3+ by default, can't seem to disable it either
Date: Fri, 23 May 2025 20:00:22 +0000
Message-ID: <196067.c2905680910@nixpkgs.nixlore.dev>
In-Reply-To: <196067@nixpkgs.nixlore.dev>
References: <196067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196067#issuecomment-2905680910
X-GitHub-Login: jecaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a simple workaround for this issue that I've found. In addition to :

```nix
networking.networkmanager.plugins = lib.mkForce [];
```

add:

```nix
nixpkgs.overlays = [(final: prev: { openconnect = null; })];
```

It simply removes the `openconnect` package using the overlay mechanism. `networkmanager` ofc needs to be rebuilt. But the resulting package doesn't depend any more on `gtk+`.

I use it with 24.11.
