From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode.fhs: won't start first time
Date: Mon, 25 Sep 2023 08:28:10 +0000
Message-ID: <246509.c1733165235@nixpkgs.nixlore.dev>
In-Reply-To: <246509@nixpkgs.nixlore.dev>
References: <246509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246509#issuecomment-1733165235
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this bug in some other electron software and overrode electron 26 with the electron 27 beta for that, which seems to work:

```nix
{
  electron_27 = self.callPackage (self.path + /pkgs/development/tools/electron/binary/generic.nix) {} "27.0.0-beta.4" {
    x86_64-linux = "sha256-wdPRBf65Tzu2N4/chNVJtEhaPRuLjUEWsghYZ00aGag=";
    headers = "sha256-ZxvJrPrQX0UUy6LkXZcCXhUkRj6FLv40d7N65eGRRcY=";
  };
}
```
