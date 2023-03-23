From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: remove pinned stdenv workaround
Date: Thu, 23 Mar 2023 08:46:26 +0000
Message-ID: <222072.c1480795307@nixpkgs.nixlore.dev>
In-Reply-To: <222072@nixpkgs.nixlore.dev>
References: <222072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222072#issuecomment-1480795307
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I check out this PR's commit c11df45c and build `driversi686Linux.amdvlk`, evaluating as `/nix/store/pch3grp1vw7q1m110k93qqsg30gppgvb-amdvlk-2023.Q1.3.drv`, it fails for me.  I don't know why.

On one machine I'm also getting configure-time error, but that's most likely what happens when your inode numbers can't fit into 32 bits (as some our packages unfortunately configure on 32-bits in a way that can't handle "large files").
