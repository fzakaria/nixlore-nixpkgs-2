From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: allow adding custom runner name suffix
Date: Wed, 15 Feb 2023 16:45:40 +0000
Message-ID: <210576.c1431667214@nixpkgs.nixlore.dev>
In-Reply-To: <210576@nixpkgs.nixlore.dev>
References: <210576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210576#issuecomment-1431667214
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about your issue a *little* bit more it makes me wonder if we went the right path with generating **unique** `systemd` services to start with... Why don't we switch to using `systemd` [templates](https://www.freedesktop.org/software/systemd/man/systemd.service.html#Service%20Templates)? A more robust answer may be for us to take advantage of the new [systemd.services.<name>.overrideStrategy](https://github.com/NixOS/nixpkgs/issues/135557#issuecomment-1295392470) option... :thinking: I think that can resolve your issue, right?
