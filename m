From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/os-release: generate from attrset
Date: Tue, 08 Mar 2022 12:16:38 +0000
Message-ID: <162168.c1061716742@nixpkgs.nixlore.dev>
In-Reply-To: <162168@nixpkgs.nixlore.dev>
References: <162168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162168#issuecomment-1061716742
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have `/etc/NIXOS` as a symlink (currently to `/dev/null`, tmpfs root, since this may be just be an empty file), and it seems that the check for `"This is not a NixOS installation!"` in `switch-to-configuration` checks that either `/etc/NIXOS` is an actual file (couldn't it just check that the path exists?) or that `os-release` has exactly the string `ID=nixos`, which broke with this PR, since this now renders to `ID="nixos"`
