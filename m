From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: 6.5 -> 6.7; fix cross compiling
Date: Sat, 22 Aug 2020 22:38:39 +0000
Message-ID: <95910.c678703883@nixpkgs.nixlore.dev>
In-Reply-To: <95910@nixpkgs.nixlore.dev>
References: <95910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95910#issuecomment-678703883
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thefloweringash according to git blame, you added the interactive cross-build check. Maybe you can shed some light on this?

It was a while ago, but as far as I can tell only the interactive case was broken and it avoided a mass rebuild according to the tags on #76598. I don’t know what changed to make this now required for the non-interactive case, but it also fails for me on master.

Testing as of 6dd60c6cac8abc95f13f8bdd068d2c18865ca8b7
```
$ git checkout 6dd60c6cac8abc95f13f8bdd068d2c18865ca8b7
[...]
HEAD is now at 6dd60c6cac8 texinfoInteractive: fix cross build

$ nix-build -A 'pkgsCross.aarch64-multiplatform.texinfo' -A 'pkgsCross.aarch64-multiplatform.texinfoInteractive'
/nix/store/4pzd5442f0l43xzhwjfh7riir4pk872l-texinfo-6.5-aarch64-unknown-linux-gnu
/nix/store/d68f5rxc8582l2vz6b9c8rwkfjmybv9f-texinfo-interactive-6.5-aarch64-unknown-linux-gnu
```
