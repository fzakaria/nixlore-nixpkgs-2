From: "dag-h" <dag-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring: unable to create new keyring
Date: Tue, 24 May 2022 13:02:11 +0000
Message-ID: <174099.c1135895044@nixpkgs.nixlore.dev>
In-Reply-To: <174099@nixpkgs.nixlore.dev>
References: <174099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174099#issuecomment-1135895044
X-GitHub-Login: dag-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using pretty much an identical setup as @MaxSchlueter and am having the same issue. I have tried managing my keyring with home-manager by setting
```nix
services.gnome-keyring = {
  enable = true;
  components = [ "pkcs11" "secrets" "ssh" ];
};
```
but I still get "No such secret collection at path: /" when creating a new password keyring in Seahorse. For the record I've set `programs.seahorse.enable = true` in my system configuration and added `libgnome-keyring` to my user packages.

@jtojnar the thread you linked seems to be about not having gnome-keyring start, but I can verify that gnome-keyring is running with `pgrep`.
