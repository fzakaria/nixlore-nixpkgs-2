From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifine: 1.16.5_HD_U_G8 -> 1.18.1_HD_U_H4
Date: Thu, 30 Dec 2021 23:00:45 +0000
Message-ID: <152414.c1003206392@nixpkgs.nixlore.dev>
In-Reply-To: <152414@nixpkgs.nixlore.dev>
References: <152414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152414#issuecomment-1003206392
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you do multiple versions? I'm new to nixpkgs.

You can use a generic builder, much like [discord](https://github.com/NixOS/nixpkgs/blob/8ac7f8d217b564953ae081c6343422ca048abacb/pkgs/applications/networking/instant-messengers/discord/default.nix), or [yuzu](https://github.com/NixOS/nixpkgs/blob/8ac7f8d217b564953ae081c6343422ca048abacb/pkgs/misc/emulators/yuzu/default.nix). See their entries in `pkgs/top-level/all-packages.nix`, they're called differently from other packages. 

I think this would deserve it's own `optifinePackages` set containting all its versions, as to not pollute `pkgs`. (See `lib.attrsets.recurseIntoAttrs` from [the nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#sec-functions-library-attrset)). The existing `optifine` attribute could just point to the latest version.

That's not a requirement for this to be merged though, just something I'd like to see in the future.
