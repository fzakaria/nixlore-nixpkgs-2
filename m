From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: *FlagsArray do not work as people expect them to
Date: Sat, 06 Feb 2021 14:16:43 +0000
Message-ID: <112054.c774484169@nixpkgs.nixlore.dev>
In-Reply-To: <112054@nixpkgs.nixlore.dev>
References: <112054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112054#issuecomment-774484169
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildFlagsArray = [ "-ldflags=" "-X main.Build=${version}" ];` is definitively wrong,
because `go build -ldflags= '-X main.Build=${version}' ./cmd/nebula` fails with "flag provided but not defined: -X main.Build".
Those flags should not work at all.

Even if it fixes the minor issue with nebula version, it is working around of bash escaping bug by adding another bug.
I see very suspicious the hurry that PR has been merged, it is like someone needs the bash escaping bug to be kept (perhaps, for the purposes of backdooring or a supply chain attack)
