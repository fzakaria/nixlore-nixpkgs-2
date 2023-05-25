From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gtk4-desktop-icons-ng-ding: add patches to make it work
Date: Thu, 25 May 2023 10:39:31 +0000
Message-ID: <233903.c1562679067@nixpkgs.nixlore.dev>
In-Reply-To: <233903@nixpkgs.nixlore.dev>
References: <233903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233903#issuecomment-1562679067
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does this extension handle the cases where both nautilus and nemo (or none) are installed? Because I think it is doing run-time lookups and trying things?

The reason I ask, is that currently installing this extension makes your system depend on both natulius and nemo, regardless of whether you are on cinnamon or gnome. Even worse, depending on how the logic works it might use the "wrong" file manager.

I don't know whether this is actually the case, so please try that out. I also don't know how to best resolve this, but maybe replacing the absolute paths by a run-time PATH lookup would be a good idea here? (of course only for those two, the util-linux binaries are correct in the patch)
