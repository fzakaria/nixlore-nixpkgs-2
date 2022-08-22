From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vam seems to fail to recognize plugin overrides
Date: Mon, 22 Aug 2022 17:12:00 +0000
Message-ID: <175493.c1222655710@nixpkgs.nixlore.dev>
In-Reply-To: <175493@nixpkgs.nixlore.dev>
References: <175493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175493#issuecomment-1222655710
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you really need vam ? I deprecated vam for reasons explained in https://github.com/NixOS/nixpkgs/pull/179039 so your best bet is to switch to boring native vim packages. The following code should work:
```
      withPython = false;
      configure = {
        packages.toto = {
          start = [{ plugin = nvim-treesitter-full; }];
        };
        customRC = ''
          lua <<LUA
            require('nvim-treesitter.configs').setup {
              highlight = {enable = true},
              indent = {enable = true},
            }
          LUA
        '';
      };
```
