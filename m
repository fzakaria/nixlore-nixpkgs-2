From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-agent: use the fixed lsb-release instead of workarounds
Date: Fri, 30 Apr 2021 16:06:46 +0000
Message-ID: <120938.c830199295@nixpkgs.nixlore.dev>
In-Reply-To: <120938@nixpkgs.nixlore.dev>
References: <120938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120938#issuecomment-830199295
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might as well decide to revert the change and fix only ssm-agent.

Yes, `megasync` seems to require `lsb_release` during the build and that won't work as `/etc/os-release` is not present inside the build sandbox (which is why our `lsb-release` package cannot be used for builds - unless we change the sandbox to contain a (more) generic `/etc/os-release` [0]).

> Sure, you can investigate and try to figure out how to fix the issue. It's your package afterall :-)

I don't think you have any bad intentions with this statement but please be careful as this can be misinterpreted (at least to me it can sound a bit like assigning responsibility or even blame with that second sentence but I'm pretty sure it's meant in a completely different way; might also just be me). @michojel can try to help if they want but this PR isn't their responsibility.

Anyway, thanks for looking into replacing some of our old `lsb_release` workarounds! :)

[0]: Or it should be possible to use a hook or wrapper for using `lsb-release` in builds. That way we wouldn't have to modify Nix.
