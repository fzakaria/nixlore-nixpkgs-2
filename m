From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: 0.10.0 -> 1.0.3
Date: Sat, 09 Jan 2021 12:04:48 +0000
Message-ID: <108004.c757139679@nixpkgs.nixlore.dev>
In-Reply-To: <108004@nixpkgs.nixlore.dev>
References: <108004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108004#issuecomment-757139679
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please don't let this PR stop someone else from picking it up. I'd drafted it thinking it would just be a version bump. It could be a while before I have time to really focus on this, sorry.

Ok, thanks for the update, I'll try to take care of the rest.

> “Add libxkbregistry as configure-time optional library.” Is this included in the package? Can it be built separately?

It is new and optional so I'd disable it for now. Installing it into a separate output seems like a nice idea but I think we should add a Meson option to install it into a different prefix first (after this PR).

> “The tests no longer rely on bash, only Python” Is it possible that this fixes the tests?

~~Still fail, I'll look into that later.~~ The're enabled now.

~~TODO (I'll try to test this on my old desktop in a few hours):~~
> - “Add /etc/xkb as extra lookup path for system data files.” Does this load from /etc or ${libxkbcommon}/etc? In the latter case, a patch like https://github.com/NixOS/nixpkgs/blob/9206c0d115c2e13767e7b770b903eda9856f78ee/pkgs/os-specific/linux/firmware/fwupd/add-option-for-installation-sysconfdir.patch might be necessary to have it working properly.

Update: Fixed now (was `${libxkbcommon}/etc`).

> - “Add an xkbcli command-line utility.” Does the utility work without changes or is some wrapping required?

Update: Yes, it works (though I didn't test all subcommands).
