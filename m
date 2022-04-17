From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mathematica: Support specifying a version via override
Date: Sun, 17 Apr 2022 06:42:42 +0000
Message-ID: <167383.c1100816109@nixpkgs.nixlore.dev>
In-Reply-To: <167383@nixpkgs.nixlore.dev>
References: <167383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167383#issuecomment-1100816109
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At the same time, the other mathematica* entries can be defined as derivatives with the version argument supplied for compatibility reasons.

I think the main motivation behind using `09.nix`, `10.nix` etc is the fact that different major versions require slightly different dependencies, and even if someone wishes to use a different minor version, it'd be best to not leave the user to take care of the details of the dependencies via their override as well. That's why I used the `minorVersion` argument, and not the whole `version` - because a different major version might require different dependencies. 
 
Additionally, both your suggestions are essentially suggestions for a much larger rewrite. I'm not afraid of big diffs though, if you are up to review it.
