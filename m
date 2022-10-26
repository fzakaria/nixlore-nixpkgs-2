From: "brprice" <brprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 22.05: emacs package lsp-treemacs broken
Date: Wed, 26 Oct 2022 21:21:09 +0000
Message-ID: <196414.c1292665868@nixpkgs.nixlore.dev>
In-Reply-To: <196414@nixpkgs.nixlore.dev>
References: <196414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196414#issuecomment-1292665868
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I am now able to work around this via an overlay:
```
final: prev: {
  emacsWithPackages = ((prev.emacsPackagesFor prev.emacs).overrideScope' (self: super: {
    melpaPackages = super.melpaPackages // {lsp-treemacs = super.melpaPackages.lsp-treemacs.override (args: {
      melpaBuild = drv: args.melpaBuild (drv // {
       version = "20220918.742";
        src = final.fetchFromGitHub {
          owner = "emacs-lsp";
          repo = "lsp-treemacs";
          rev = "f7ae97560cfbc88e781a2d5b9253dace7175b918";
          sha256 = "09zcv0zjzikf1f5l6bkjafwb6icx4vpd625as01d4b2cywnzsyhl";
      };});
    });};
  })).withPackages;
}
```
