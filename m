From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Mon, 09 May 2022 06:08:54 +0000
Message-ID: <172009.c1120681293@nixpkgs.nixlore.dev>
In-Reply-To: <172009@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#issuecomment-1120681293
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please change this
`stdenv = gcc10Stdenv;`
in all-packages.nix 
to
`stdenv = if stdenv.cc.isGNU then gcc10Stdenv else stdenv;`
 or otherwise we run into problems on non-linux
