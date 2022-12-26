From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prettier-plugin-astro: init at 0.1.1
Date: Mon, 26 Dec 2022 21:41:40 +0000
Message-ID: <180181.c1365476437@nixpkgs.nixlore.dev>
In-Reply-To: <180181@nixpkgs.nixlore.dev>
References: <180181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180181#issuecomment-1365476437
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am also interested as to how to work around [xtuc/webassemblyjs#1132](https://github.com/xtuc/webassemblyjs/issues/1132). In general, can we avoid completely blocking any nodePackages changes just because of one upstream issue?

@darichey 

Just to let you know. The solution is to set a fixed version of the broken package to a version before the break occours. 

The current architecture of nodePackages in nixpkgs does not allow isolated package builds because everything (‚nodePackages‘) is only one really big derivation. There are some approaches to solve this issue (like dream2nix) but they are not ready yet to be integrated into nix.
