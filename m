From: "kamidon" <kamidon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.emacs.package does not add packages from main package set
Date: Tue, 07 Sep 2021 17:09:54 +0000
Message-ID: <96975.c914478269@nixpkgs.nixlore.dev>
In-Reply-To: <96975@nixpkgs.nixlore.dev>
References: <96975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96975#issuecomment-914478269
X-GitHub-Login: kamidon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem here is that the elisp is in a separate output. Try:
```
services.emacs.package = pkgs.emacsWithPackages (epkgs: [
    pkgs.notmuch.emacs
  ] ++ (with epkgs.melpaStablePackages; [
      # Melpa packages you want.
  ]));
```
