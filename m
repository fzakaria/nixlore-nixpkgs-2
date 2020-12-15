From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The NixOS SD image cannot be cross-compiled
Date: Tue, 15 Dec 2020 06:08:36 +0000
Message-ID: <106759.c745075828@nixpkgs.nixlore.dev>
In-Reply-To: <106759@nixpkgs.nixlore.dev>
References: <106759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106759#issuecomment-745075828
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

^ New spidermonkey bug report.

Turns out polkit (and therefore also udisks) depends on in, so we can't skip it either.

However, with:

```
  security.polkit.enable = false;
  services.udisks2.enable = false;
```

and merging open fixes locally, I was at least able to build an sdcard image!
