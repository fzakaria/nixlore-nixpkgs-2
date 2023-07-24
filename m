From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: update eggs
Date: Mon, 24 Jul 2023 19:41:13 +0000
Message-ID: <244190.c1648503337@nixpkgs.nixlore.dev>
In-Reply-To: <244190@nixpkgs.nixlore.dev>
References: <244190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244190#issuecomment-1648503337
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand how starting a chicken http server will be used for testing. Is it just to test the http-client egg?

My intention was to test, that the ecosystem with its eggs in general is working. A few other ecosystems in nixpkgs have some like a "withPackages" wrapper. So for example Python has `python3.withPackages(ps: [ps.addict])` . With gives you a wrapped python, where this package can be imported.

Currently, we dont have that for chicken, so that we have to manually set the `CHICKEN_REPOSITORY_PATH` environment variable to point to the other packages. At least I have not found another way to be able to import the eggs. 

My plan is first to make such a wrapper available for chicken, which then could be used in the nixos test. This should make it easy to test the ecosystem. If chicken then is able to serve a website and retrieve it too, I would conclude, that the ecosystem in general is not broken.
