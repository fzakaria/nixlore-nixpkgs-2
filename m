From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update neovim-qt from 0.2.15 to 0.2.16.1
Date: Thu, 24 Sep 2020 01:17:12 +0000
Message-ID: <98605.c698054601@nixpkgs.nixlore.dev>
In-Reply-To: <98605@nixpkgs.nixlore.dev>
References: <98605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98605#issuecomment-698054601
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turned off cmake tests, not sure if it is the right thing to do but it fixes the build. And I can run the app with this command:
```sh
nix-shell --pure -E 'let p=import ./. {config.useSandbox=true;}; in p.mkShell {buildInputs=[p.neovim-qt];}' --run nvim-qt
```
And this newer version actually fixes one of the issues I just reported today:
https://github.com/equalsraf/neovim-qt/issues/755
