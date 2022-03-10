From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/github-runner: Improve description of `url`
Date: Thu, 10 Mar 2022 10:46:04 +0000
Message-ID: <163547.c1063915453@nixpkgs.nixlore.dev>
In-Reply-To: <163547@nixpkgs.nixlore.dev>
References: <163547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163547#issuecomment-1063915453
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You cannot, however, do a registration on each start as the `token` is rather short-lived (~ 1 hour). To use this approach, we'd need support for PATs. It still wouldn't work for the registration tokens though.

Hm, that’s a good point.

PAT support has been added to the runner end of last year iirc, but you are right that wouldn’t help much for the organization tokens.

Most of this debugging was that the github-runner codebase is truly not very good (I had to read a nontrivial amount of it and work with their horrible logging scheme to figure out why the NotFound error was thrown), and that apparently the (completely undocumented) registration endpoint changed behavior in the meantime.
