From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/os-release: generate from attrset
Date: Tue, 08 Mar 2022 12:45:01 +0000
Message-ID: <162168.c1061739279@nixpkgs.nixlore.dev>
In-Reply-To: <162168@nixpkgs.nixlore.dev>
References: <162168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162168#issuecomment-1061739279
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Couple of things here.

1. are you by chance creating /etc/NIXOS using tmpfiles? If so, instead of creating a link to /dev/null, you can use
   the "f" command to create an empty file instead.

2. there is no reason that I can think of that /etc/NIXOS couldn't be a symlink though

3. the check for ID=nixos is definitely broken as there is nothing wrong with it being quoted

Can you confirm 1?
