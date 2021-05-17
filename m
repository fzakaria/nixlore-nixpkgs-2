From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/cagebreak: Fix the test
Date: Mon, 17 May 2021 15:50:11 +0000
Message-ID: <123381.c842435097@nixpkgs.nixlore.dev>
In-Reply-To: <123381@nixpkgs.nixlore.dev>
References: <123381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123381#issuecomment-842435097
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should theoretically work (at least it does for Sway and Cage) but Cabebreak still segfaults:
```
machine # [    9.422649] .cagebreak-wrap[934]: segfault at 8 ip 0000000000408574 sp 00007ffe61aeadb0 error 4 in .cagebreak-wrapped[407000+d000]
machine # [    9.424248] Code: f4 ff ff 4c 8b 84 24 70 01 00 00 8d 45 01 48 89 c5 49 8b 3c c0 48 85 ff 75 e4 4c 89 c7 e8 84 f4 ff ff 48 8b bc 24 18 01 00 00 <48> 8b 47 08 4c 8d 6f d8 48 8d 68 d8 48 39 df 75 0e eb 36 66 0f 1f
```
@berbiche do you happen to have any ideas? Is the configuration file maybe not valid anymore or something like that?
**Edit:** If I try to reproduce the test manually on my test system it works as expected. So I guess the segfault isn't really related to Cagebreak then (maybe some wlroots functions cause problems with LLVMpipe/virtio).
Edit2: Oops, my bad...
