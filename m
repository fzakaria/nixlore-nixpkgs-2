From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: Split `mkdir` mode into `chmod` command for clarity
Date: Mon, 17 Jul 2023 14:59:52 +0000
Message-ID: <236745.c1638324256@nixpkgs.nixlore.dev>
In-Reply-To: <236745@nixpkgs.nixlore.dev>
References: <236745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236745#issuecomment-1638324256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also can't reopen but I also think that the changes are not that helpful. The mountPoint variable must exist otherwise there cannot be a directory mounted at it, so the extra mkdir is unnecessary and could create more confusion in the future. I am not sure if the other mkdirs have a similar problems but I am a bit worried that we break things if you are just following shellcheck without taking context into account.
