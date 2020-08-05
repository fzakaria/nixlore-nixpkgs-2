From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: add build action
Date: Wed, 05 Aug 2020 06:47:48 +0000
Message-ID: <94658.c669013806@nixpkgs.nixlore.dev>
In-Reply-To: <94658@nixpkgs.nixlore.dev>
References: <94658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94658#issuecomment-669013806
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We may want to see about getting the required status checks working if we're going to start adding more actions.

I don't think with the current CI infrastructure we will get required status checks, @grahamc was concerned about the availability of ofborg. The `Wait for ofborg` action improves the situation because if ofborg is down users will get an indication for that. This can be further improved if ofborg would create one succeeding check even before the evaluation finishes and also create the evaluation checks before it actually start the evaluation. The current check api is buggy with w.r.t. external checks and only exposes finished checks and not pending one, I also tried web scraping however github only exposes CI status to logged in users...
