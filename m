From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake generates incorrect compilation database with missing include path.
Date: Thu, 18 Mar 2021 15:15:39 +0000
Message-ID: <104622.c802010748@nixpkgs.nixlore.dev>
In-Reply-To: <104622@nixpkgs.nixlore.dev>
References: <104622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104622#issuecomment-802010748
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the gcc wrapper is biting us here.
If you unset the following everything should work fine.
```
unset NIX_CFLAGS_COMPILE_FOR_TARGET
unset NIX_CFLAGS_COMPILE
unset NIX_LDFLAGS
unset NIX_LDFLAGS_FOR_TARGET
```
