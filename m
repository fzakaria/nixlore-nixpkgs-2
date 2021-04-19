From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Core dump at login when using `services.xserver.extraLayouts`
Date: Mon, 19 Apr 2021 21:42:49 +0000
Message-ID: <119811.c822805523@nixpkgs.nixlore.dev>
In-Reply-To: <119811@nixpkgs.nixlore.dev>
References: <119811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119811#issuecomment-822805523
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj thank you!

FTR, if i save the file as `/etc/nixos/xkb/symbols/hu_attila`, then i can do the following to test it from the terminal:

```
setxkbmap -I/etc/nixos/xkb hu_attila -print | xkbcomp -I/etc/nixos/xkb - $DISPLAY
```

**and** at the same time i can also add this to my nixos config to use it:

```
  services.xserver.extraLayouts.hu_attila = {
    description = "Attila's modified hu layout";
    languages   = [ "hun" ];
    symbolsFile = ./xkb/symbols/hu_attila;
  };
```

but back to the original issue: if it's easy to add, then it would be nice if the xkb config could be compiled and the output sanity checked at build time. and/or add this hint to the documentation about how to test your config manually. it would have spared me a long compile, and being locked out from the GUI login.

but feel free to close this issue if it's not feasible.
