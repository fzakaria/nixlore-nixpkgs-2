From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: init at 0.9.2
Date: Fri, 02 Jul 2021 10:37:43 +0000
Message-ID: <128889.c872900254@nixpkgs.nixlore.dev>
In-Reply-To: <128889@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889#issuecomment-872900254
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you wan't it to use lld, you must add 
```nix
{
  EXTRA_LDFLAGS = "--ld-path=${lld_12}/bin/ld.lld";
}
```
I tried with LTO on and it doesn't seem too long :
```nix
{
  LTO = 1;
}
```
Also, ldd seems to fail linking libcrypto and libz, not sure why, this can be easily fixed with an autopathelfHook though
