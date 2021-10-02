From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim-utils: fix dependency graph
Date: Sat, 02 Oct 2021 19:07:15 +0000
Message-ID: <140118.c932805564@nixpkgs.nixlore.dev>
In-Reply-To: <140118@nixpkgs.nixlore.dev>
References: <140118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140118#issuecomment-932805564
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hum the test with base16-vim used to succeed, why is that ? 

The initial problem was that 
```
Plug '/nix/store/xxx-vimplugin/./` 
```
failed to work with vim plug because of the trailing "./". Wouldn't just not writing the last part be enough instead of this complex stuff ?instead of having `stripDots pkg.rtp` just use `pkg` in plugImpl.
Alternatively one could try to fix vim-plug too.
