From: "novoxd" <novoxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi + i915 is not working (again)
Date: Sun, 07 Feb 2021 11:31:34 +0000
Message-ID: <112031.c774658441@nixpkgs.nixlore.dev>
In-Reply-To: <112031@nixpkgs.nixlore.dev>
References: <112031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112031#issuecomment-774658441
X-GitHub-Login: novoxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should probably be using `LIBVA_DRIVER_NAME=i965`.


That's correct, you can check in message upper:
```
LIBVA_DRIVER_NAME=i915 vainfo
```
A am interested mostly in i915 cause on my machines it shows the best result versus iHD.

Btw it is not just all, I have problems with iHD too. The vainfo works for it. But anything with gpu acceleration hangs, mpv cant display anything, chrome just hangs after launches. All system performs badly and there is awful tearing (especially on window movement or scroll). But I guess this problem is more complicated and I totally don't know how to find what is wrong. The only clue what I have - on my Arch setup after update I have the same problem. Maybe there are some changes in the i915 module, maybe something else. 

What good with i915 - It has a reasonable error message. But I am afraid that after fixing it nothing global will change. 

Btw, maybe the problem is because of modern hardware - i5-10210U . On my older laptop, all works perfectly with the intel driver.
