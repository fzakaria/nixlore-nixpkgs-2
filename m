From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: add Olimex A64 OLinuXino
Date: Fri, 04 Aug 2023 18:38:01 +0000
Message-ID: <156034.c1666029720@nixpkgs.nixlore.dev>
In-Reply-To: <156034@nixpkgs.nixlore.dev>
References: <156034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156034#issuecomment-1666029720
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, first off, please open a new issue and ping relevant people for new problems not related to a given PR or issue.

* * *

Hm right, the U-Boot update in ~~#227947~~ #218816 was merged without building all variants.

I suspect all allwinner boards will have this issue. add `SCP = "/dev/null";` to the attributes given to that build, e.g. right under `BL31`. (Or provide the proper SCP [crust] build output.)
