From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes #19154 missing permissions for k3b
Date: Sun, 24 Apr 2022 00:24:20 +0000
Message-ID: <163883.c1107672391@nixpkgs.nixlore.dev>
In-Reply-To: <163883@nixpkgs.nixlore.dev>
References: <163883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163883#issuecomment-1107672391
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took another look at this and realized I glossed over it too quickly before. You don't guard the configuration with `mkIf` so if we merge this it will install `k3b` on every machine running NixOS regardless of whether they set `programs.k3b.enable` or not.

How about [this](https://github.com/NixOS/nixpkgs/compare/master...aanderse:nixos/k3b?expand=1)?
