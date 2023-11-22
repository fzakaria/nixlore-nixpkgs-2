From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/release: deprecate phases
Date: Wed, 22 Nov 2023 09:51:07 +0000
Message-ID: <216060.c1822436915@nixpkgs.nixlore.dev>
In-Reply-To: <216060@nixpkgs.nixlore.dev>
References: <216060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216060#issuecomment-1822436915
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stunkymonkey I am not sure I have set opinion on this change. Maybe just a few thoughts:
* Removing  "phases" here has no big benefit. It will now run all phases and just take longer.
* The channel build is no typical build that fits the schema of `mkDerivation` with all its phases. So the arguments made in https://github.com/NixOS/nixpkgs/issues/28910 about keeping the build clean do not really apply here.
* Could `mkDerivation`  be replaced with `runCommand` here?
