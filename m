From: "bosu" <bosu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: allow booting VM with the custom kernel
Date: Mon, 04 Apr 2022 11:11:53 +0000
Message-ID: <165583.c1087423327@nixpkgs.nixlore.dev>
In-Reply-To: <165583@nixpkgs.nixlore.dev>
References: <165583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165583#issuecomment-1087423327
X-GitHub-Login: bosu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 
> I'm not convinced that we shouldn't have `-` in the names.
> The names are generally hostnames, which generally have `-` instead of `_` because of DNS, although `_` is allowed by posix(?).
> I don't recall this issue being settled, so you could either contribute to that, which is more research and implementation work or you could sanitize the name here.

Creating names containing `-` is impossible right now. This is the error that I get:
```
error: Cannot create machines out of (kernel-test-vm)!                                                                 
All machines are referenced as python variables in the testing framework which will break the                          
script when special characters are used.                   
                                                                                                                       
This is an IMPLEMENTATION ERROR and needs to be fixed. Meanwhile,
please stick to alphanumeric chars and underscores as separation.
```
IMHO, the patch in question doesn't make the problem worse.
