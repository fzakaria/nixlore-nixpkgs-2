From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Increase number of retries in testing
Date: Sat, 17 Dec 2022 00:20:40 +0000
Message-ID: <205983.c1355864482@nixpkgs.nixlore.dev>
In-Reply-To: <205983@nixpkgs.nixlore.dev>
References: <205983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205983#issuecomment-1355864482
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My 2 cents but I think we should use exponential backoff here, under heavy load, the new values might not be enough and sometimes Hydra may encounter unexpected performance issues.

I don't know if we have global timeouts in the tasks, but if we do so, we should defer to them and let the scheduler do its work.

If we do not, I would rather have the problem be expressed as: the test should pass under 30 minutes.

Finally, if this PR is urgent to fix a practical problem, I have nothing against being merged as-is, but I would love to have a tracking issue of this kind of matter ("voodoo magic attempts with timeouts related to flaky tests in Hydra")
