From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix expose forAllSystems
Date: Wed, 28 Dec 2022 14:00:20 +0000
Message-ID: <208020.c1366673235@nixpkgs.nixlore.dev>
In-Reply-To: <208020@nixpkgs.nixlore.dev>
References: <208020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208020#issuecomment-1366673235
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since systems.flakeExposed is arbitrary 

Can you explain why it's arbitrary? It's based on the RFC how we define tiers for nixpkgs support.

> I don't think combining the two into a single function is the right thing to do. 

But that's literally what nixpkgs does and anything that consumes nixpkgs will at most suppport this kind of systems. Why is it OK to be used in nixpkgs but not the consumers of nixpkgs?

> Please use genAttrs systems.flakeExposed instead of forAllSystems. I'm sorry.

So all flakes out there are using this composition and we should instruct them to use it, but we should forbid making it one function?
