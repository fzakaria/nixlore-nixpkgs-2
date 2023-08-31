From: "accelbread" <accelbread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.tpm2-pytss
Date: Thu, 31 Aug 2023 04:17:06 +0000
Message-ID: <252023.c1700343281@nixpkgs.nixlore.dev>
In-Reply-To: <252023@nixpkgs.nixlore.dev>
References: <252023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252023#issuecomment-1700343281
X-GitHub-Login: accelbread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The overlay I'm using until there is a better fix is:

```nix
final: prev: {
  python3 = prev.python3.override {
    packageOverrides = _: prev: {
      # TODO: Remove when fixed in nixpkgs
      tpm2-pytss = prev.tpm2-pytss.overridePythonAttrs {
        hardeningDisable = [ "fortify" ];
      };
    };
  };
}
```
