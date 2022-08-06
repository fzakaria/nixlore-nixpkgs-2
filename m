From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juliaup: init at 1.6.12
Date: Sat, 06 Aug 2022 15:13:59 +0000
Message-ID: <184592.c1207231917@nixpkgs.nixlore.dev>
In-Reply-To: <184592@nixpkgs.nixlore.dev>
References: <184592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184592#issuecomment-1207231917
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't seem to add `julia` to the path.

In order to make juliaup add the binaries to path, you need to call `juliaup config modifypath true` which is a config-subcommand that is only available with the selfupdate feature. But this feature isn't meant to be used by distribution packages because it only works if juliaup is installed with the juliaupinstaller cf https://github.com/JuliaLang/juliaup/issues/236#issuecomment-1024959357.

So I think your best option is to open an issue on home-manager to add a julia module.
