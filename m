From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libreoffice Base crashes at start
Date: Sat, 28 Jan 2023 19:16:22 +0000
Message-ID: <212659.c1407467377@nixpkgs.nixlore.dev>
In-Reply-To: <212659@nixpkgs.nixlore.dev>
References: <212659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212659#issuecomment-1407467377
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is working for me now with `libreoffice-fresh` on nixpkgs master@2287bee5ab. I'm not sure what I did to make it work, though. One thing I did that may have helped is to `rm -rf ~/.config/libreoffice`.

I was straceing libreoffice to see what was going on. I noticed it was reading the wrong JDK path in the Nix store. It should be using the one available at `libreoffice-fresh.jdk`. But it was reading a different one that didn't contain the SQL classes, as indicated in the error message.

Perhaps there was some configuration pointing it to the wrong JDK? This was my first time using Libreoffice Base, and I don't recall ever doing any JDK configuration in LibreOffice.
