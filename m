From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] fetchurl: Support URLs with spaces in them
Date: Mon, 15 Nov 2021 14:06:40 +0000
Message-ID: <146118.c968943991@nixpkgs.nixlore.dev>
In-Reply-To: <146118@nixpkgs.nixlore.dev>
References: <146118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146118#issuecomment-968943991
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchurl` is usually used in a FOD context which is why nothing really changes.

@roberth I wanted to place this against staging so it's more likely for problems to get discovered without actually breaking master. Also I didn't want this to go into 21.11 because I would call `fetchurl` a release-critical package and those don't accept changes anymore iirc ;)
The test case is something I will do (although I'm kind of opposed to it because I'm too lazy ;)). The structured attrs will probably not work here because they generate JSON and I can already smell a cyclic dependency between `jq` and `fetchurl`.
