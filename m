From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: remove isMachO helper function
Date: Thu, 16 Sep 2021 23:12:02 +0000
Message-ID: <138186.c921323987@nixpkgs.nixlore.dev>
In-Reply-To: <138186@nixpkgs.nixlore.dev>
References: <138186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138186#issuecomment-921323987
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a good approach IMO.

Does this help at all:
```
# echo -n $'\xfe\xed\xfa\xcf' | hexdump
0000000 fe ed fa cf                                    
0000004
# echo -n $'\xfe'$'\xed'$'\xfa'$'\xcf' | hexdump
0000000 fe ed fa cf                                    
0000004
```
