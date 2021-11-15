From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build `darwin.diskdev_cmds` on M1 macbook
Date: Mon, 15 Nov 2021 13:09:06 +0000
Message-ID: <145168.c968894068@nixpkgs.nixlore.dev>
In-Reply-To: <145168@nixpkgs.nixlore.dev>
References: <145168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145168#issuecomment-968894068
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the way forward here is to conditionally merge in parts of the attrset depending on the architecture. `macosPackages_11_0_1` already defines a more recent version of `diskdev_cmds` for aarch64-darwin.

Parts of this attrset are very interconnected though so I'm not sure whether it's going to be so easy to bump parts of it.
