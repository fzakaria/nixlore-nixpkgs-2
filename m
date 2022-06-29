From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc locales cause nixos-rebuild to fail
Date: Wed, 29 Jun 2022 10:32:45 +0000
Message-ID: <179486.c1169815892@nixpkgs.nixlore.dev>
In-Reply-To: <179486@nixpkgs.nixlore.dev>
References: <179486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179486#issuecomment-1169815892
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#179194 fixed this for me. However it is [not yet in nixos-unstable](https://nixpk.gs/pr-tracker.html?pr=179194). In the meantime, you can try setting [`supportedLocales`](https://search.nixos.org/options?channel=unstable&show=i18n.supportedLocales&query=locales) manually like so:

```nix
i18n.supportedLocales = [
  "en_US.UTF-8/UTF-8"
  "de_DE.UTF-8/UTF-8"
];
```
