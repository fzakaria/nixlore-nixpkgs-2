From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOs: Can't connect to a WEP network: failure to add network: invalid message format
Date: Wed, 15 Jun 2022 20:37:35 +0000
Message-ID: <177501.c1156906708@nixpkgs.nixlore.dev>
In-Reply-To: <177501@nixpkgs.nixlore.dev>
References: <177501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177501#issuecomment-1156906708
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, thanks a lot for pointing this! That's a bit strange to remove WEP, is there any reasons for that? In particular, shouldn't NixOs enable this by default? Is it to force people to update their internet Box to the secure WPA? Unless Windows is doing the same, I guess it will only cause issues to linux users.

I only became aware of this change when you opened this issue and I went looking for the cause. I'm not a maintainer of `wpa_supplicant`, but WEP has been deprecated and discouraged from use for nearly 2 decades now. It appears that at least Fedora and Debian kept WEP support for now, and I'm not aware of what the situation is with Windows or macOS but a quick search suggests that Windows 11 might be dropping WEP too, soon.

I don't really have strong feelings about this subject either way - I'm not going to push to do anything about it, sorry :slightly_smiling_face: 
If you feel strongly about this being reenabled by default, I think opening a PR/posting in Matrix or Discourse might be the way to try and get wider input.

> Also, shall I play with overrideAttrs to set CONFIG_WEP=y, or is there a more modern approach?

That sounds right. You'll want to add it to `extraConfig`.
