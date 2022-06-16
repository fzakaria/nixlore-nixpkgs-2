From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update to 22.05 beta errors on configuration.nix
Date: Thu, 16 Jun 2022 04:40:28 +0000
Message-ID: <175245.c1157224580@nixpkgs.nixlore.dev>
In-Reply-To: <175245@nixpkgs.nixlore.dev>
References: <175245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175245#issuecomment-1157224580
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you're trying to do two different things here: changing how the derivation is built, and customizing the final vim package. try this:
```
vim = (super.vim_configurable.override { guiSupport = false; }).customize {
  name = "vim";
  vimrcConfig.customRC = ''
    set mouse-=a
  '';
};
```
