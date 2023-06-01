From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [23.05]Build failure: uboot for riscv
Date: Thu, 01 Jun 2023 10:57:37 +0000
Message-ID: <235179.c1571825499@nixpkgs.nixlore.dev>
In-Reply-To: <235179@nixpkgs.nixlore.dev>
References: <235179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235179#issuecomment-1571825499
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can either copy the patch, or append the following to makeFlags (extraMakeFlags if you are using buildUBoot)
```
"ARCH_C=c_zicsr_zifencei"
```
This will append the required extensions to the end of the march option

Your comments and repro were very helpful in finding this
