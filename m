From: "ahmedelgabri" <ahmedelgabri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neomutt
Date: Sat, 09 Sep 2023 12:18:49 +0000
Message-ID: <232074.c1712498398@nixpkgs.nixlore.dev>
In-Reply-To: <232074@nixpkgs.nixlore.dev>
References: <232074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232074#issuecomment-1712498398
X-GitHub-Login: ahmedelgabri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, the latest fix didn't work for my Intel Mac, some tests are failing for me. [error.log](https://github.com/NixOS/nixpkgs/files/12565715/error.log)

I tested using `shell.nix` because I didn't know how to do overrides from the CLI
```nix
with import <nixpkgs>
{
  overlays = [
    (_: prev: {
      notmuch = prev.notmuch.override {
        withEmacs = false;
      };
    })
  ];
};
mkShell {
  # name = "";
  buildInputs = [
    (neomutt.override {
      enableLua = true;
    })
  ];
}

```
