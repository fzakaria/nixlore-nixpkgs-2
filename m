From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: *FlagsArray do not work as people expect them to
Date: Sat, 06 Feb 2021 12:23:02 +0000
Message-ID: <112054.c774469539@nixpkgs.nixlore.dev>
In-Reply-To: <112054@nixpkgs.nixlore.dev>
References: <112054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112054#issuecomment-774469539
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Who cares how nebula displays the version?
It is too minor an issue to fix.

The real issue is:
1. `buildFlagsArray = [ "-ldflags='-X main.Build=${version}'" ];` resulted in empty version
2. `buildFlagsArray = [ "-ldflags=" "'-X main.Build=${version}'" ];` resulted in build success (should be build error)
