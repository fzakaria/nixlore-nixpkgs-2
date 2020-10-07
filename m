From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12.1.1 is broken
Date: Wed, 07 Oct 2020 00:13:26 +0000
Message-ID: <96490.c704618238@nixpkgs.nixlore.dev>
In-Reply-To: <96490@nixpkgs.nixlore.dev>
References: <96490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96490#issuecomment-704618238
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we just use `wrapProgram` to set `USE_WOLFRAM_LD_LIBRARY_PATH=1`? Something like
```
installPhase = ''
  ...
  wrapProgram $out/libexec/Mathematica --set USE_WOLFRAM_LD_LIBRARY_PATH 1
''
```
