From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: console.font not applied; systemd-vconsole-setup fails
Date: Sun, 30 May 2021 14:34:06 +0000
Message-ID: <124170.c851009939@nixpkgs.nixlore.dev>
In-Reply-To: <124170@nixpkgs.nixlore.dev>
References: <124170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124170#issuecomment-851009939
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it's caused by #119096 . @davidak 
The patch for path to `gzip` is removed in https://github.com/NixOS/nixpkgs/pull/119096/files#diff-9bf5ed26d6a5084e2a092ff8fb77ca5645fe4a9c07f666006b9a3a6dcd1340f3L41-L44
The original code is renamed to `src/libkbdfile/kbdfile.c` but still need to patch: https://github.com/legionus/kbd/blob/v2.4.0/src/libkbdfile/kbdfile.c#L23-L26

BTW: Another patch is also removed in that PR. It seems to make customization not possible. I'm also wondering why it's removed. https://github.com/NixOS/nixpkgs/blob/7cdc46f4e3cccd17b04ebe120a02e0906a91761f/pkgs/os-specific/linux/kbd/search-paths.patch
