From: "jrobsonchase" <jrobsonchase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Fix installed version regexp
Date: Thu, 30 Sep 2021 15:48:05 +0000
Message-ID: <140046.c931444779@nixpkgs.nixlore.dev>
In-Reply-To: <140046@nixpkgs.nixlore.dev>
References: <140046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140046#issuecomment-931444779
X-GitHub-Login: jrobsonchase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the `0-9` to `\d` and added `[^)]+` outside of the capture group. Ready for another review pass.

I'm still on the fence about capturing vs not capturing the extra suffix like in the arch case. Could be swayed either way.

I'm also not sure that [this check](https://github.com/NixOS/nixpkgs/blob/b8ad1c3282774603042b3c7bc2aed74bb5fe1cdb/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L227) is actually correct. Should it be "always upgrade and never downgrade" or "make it match the version the module expects?" If the later, an equivalence check would be better than the string order.
