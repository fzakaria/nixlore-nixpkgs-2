From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openexr_2: fix IlmImf test timeout
Date: Mon, 03 Jul 2023 10:15:55 +0000
Message-ID: <240660.c1617815012@nixpkgs.nixlore.dev>
In-Reply-To: <240660@nixpkgs.nixlore.dev>
References: <240660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240660#issuecomment-1617815012
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, if it needs a space I think it will work to use `cmakeFlagsArray` in bash.  Something like this:

```nix
postConfigure = ''
  cmakeFlagsArray+=(-DCMAKE_CTEST_ARGUMENTS="--timeout 3600")
'';
```
