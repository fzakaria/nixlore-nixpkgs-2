From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-tty: skip build qt5 and gtk2 libraries
Date: Wed, 04 Nov 2020 11:13:44 +0000
Message-ID: <96306.c721670651@nixpkgs.nixlore.dev>
In-Reply-To: <96306@nixpkgs.nixlore.dev>
References: <96306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96306#issuecomment-721670651
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of modifying the derivation; why not just use an `override` ?  Does adding this to your overlay fix it for you?:
```nix
self: super: {
  pinentry-tty =  super.pinentry.override { enabledFlavors = [ "curses" "tty" ];};
}
```

the arguments are there for you to supply if you want something custom.
