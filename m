From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapProgram: preserve the original program filename
Date: Thu, 29 Sep 2022 19:44:50 +0000
Message-ID: <192086.c1262735956@nixpkgs.nixlore.dev>
In-Reply-To: <192086@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086#issuecomment-1262735956
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is viable, but what about creating an alternative ELF interpreter that does the wrapping instead? This way we could trivially keep the same executable name, while the wrapping is all handled by the interpreter (which you can view with `file $out/bin/some-executable`). As far as I can see this wouldn't have any of the previously-mentioned downsides.
