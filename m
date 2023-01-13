From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dangerous race conditions and non-atomic procedures in luksroot.nix HMAC-SHA1 procedure leads to data loss
Date: Fri, 13 Jan 2023 08:07:51 +0000
Message-ID: <210329.c1381453495@nixpkgs.nixlore.dev>
In-Reply-To: <210329@nixpkgs.nixlore.dev>
References: <210329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210329#issuecomment-1381453495
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only way we can make the boot process detect this scenario is by using `luksAddKey` to have the old key always be valid until rotation is successful, then we can use `lukeRemoveKey` to remove the old salt and challenge. That is entirely possible, but I wonder if some security expert will tell us this is insecure?
