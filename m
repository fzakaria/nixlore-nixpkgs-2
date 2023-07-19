From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: update eggs
Date: Wed, 19 Jul 2023 19:36:45 +0000
Message-ID: <244190.c1642651051@nixpkgs.nixlore.dev>
In-Reply-To: <244190@nixpkgs.nixlore.dev>
References: <244190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244190#issuecomment-1642651051
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how should we automate this?

I think ultimately the implementation should be like this: https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/update-terraform-providers.yml

But the changes in the ecosystem happen so infrequently, that I would suggest a minimal of a 3 month period between updates. And for such a low frequency, I dont know if automating this would be worth it. 

But even before automation we should have some tests in place. I am thinking about a NixOS test with some of the popular packages. Maybe starting a chicken http server and letting a chicken http client connect to it.
This is something that the automation could then run and mark the PR either as ready ( tests succeed ) or as draft ( tests fail).

Also I have some changes prepared with regard to cross compilation, that I want to get in first and some tests for that would be good as well.
