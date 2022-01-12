From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] PHP should be compiled with ZTS or not ?
Date: Wed, 12 Jan 2022 16:59:23 +0000
Message-ID: <154774.c1011257912@nixpkgs.nixlore.dev>
In-Reply-To: <154774@nixpkgs.nixlore.dev>
References: <154774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154774#issuecomment-1011257912
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if we change this line to false:

https://github.com/NixOS/nixpkgs/blob/b2737d4980a17cc2b7d600d7d0b32fd7333aca88/pkgs/development/interpreters/php/generic.nix#L53

PHP will still be built with ZTS due to

https://github.com/php/php-src/blob/5b01c4863fe9e4bc2702b2bbf66d292d23001a18/sapi/apache2handler/config.m4#L119

```
$ nix shell -f . apacheHttpd.dev -c sh -c '$(apxs -q SBINDIR)/$(apxs -q TARGET) -V' | grep threaded
  threaded:     yes (fixed thread count)
```
