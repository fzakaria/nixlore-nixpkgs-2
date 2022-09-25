From: "Baitinq" <Baitinq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: users.user."user".openssh.authorizedKeys.keys doesnt have expected behaviour
Date: Sun, 25 Sep 2022 11:28:09 +0000
Message-ID: <192598.c1257173691@nixpkgs.nixlore.dev>
In-Reply-To: <192598@nixpkgs.nixlore.dev>
References: <192598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192598#issuecomment-1257173691
X-GitHub-Login: Baitinq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SOLUTION:

Turns out I had to add this to the hardware configuration as to fix tmpfs / permissions:

```
fileSystems."/".options = [ "defaults" "mode=755" ];
```
