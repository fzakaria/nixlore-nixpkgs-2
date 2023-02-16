From: "kwbauson" <kwbauson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: allow adding custom runner name suffix
Date: Thu, 16 Feb 2023 13:36:23 +0000
Message-ID: <210576.c1433099133@nixpkgs.nixlore.dev>
In-Reply-To: <210576@nixpkgs.nixlore.dev>
References: <210576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210576#issuecomment-1433099133
X-GitHub-Login: kwbauson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, I don't think so by itself? It could be an alternative to the existing `serviceOverrides` option, but I'm happy with that :sweat_smile:. The reason I can't just override a small piece of the module for my case (multiple deploys of the same nixos configuration having unique names for their runners) is that `github-runner` itself is largely configured in bash, so any "odd" configuration like this has to be built into the module instead of letting the runner program handle it. If `github-runner` allowed itself to be configured by environment variables or json, it'd be easier to allow arbitrary module-consumer changes, but sadly the runner doesn't seem to support that
