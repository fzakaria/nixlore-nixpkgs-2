From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: manage extensions -> ValueError: Namespace Gtk not available
Date: Fri, 21 Oct 2022 10:06:16 +0000
Message-ID: <197044.c1286740552@nixpkgs.nixlore.dev>
In-Reply-To: <197044@nixpkgs.nixlore.dev>
References: <197044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197044#issuecomment-1286740552
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably broken by `strictDeps`.

You can actually install the following for now:

```nix
(inkscape-with-extensions.override {
  inkscapeExtensions = [
    inkscape-extensions.applytransforms
  ];
})
```
