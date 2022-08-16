From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: fix adding xdg-open to PATH
Date: Tue, 16 Aug 2022 15:31:19 +0000
Message-ID: <186982.c1216800165@nixpkgs.nixlore.dev>
In-Reply-To: <186982@nixpkgs.nixlore.dev>
References: <186982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186982#issuecomment-1216800165
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surprised you ran into this, many apps don't add this to the path/wrap it, and instead rely on `environment.systemPackages` having it from having a desktop environment enabled.

Adding it to the path from the package input like this makes it harder to swap out your implementation of `xdg-utils`/`xdg-open` at runtime as this package won't respect the version on the system path.
