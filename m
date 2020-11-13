From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Fri, 13 Nov 2020 04:40:06 +0000
Message-ID: <103138.c726503350@nixpkgs.nixlore.dev>
In-Reply-To: <103138@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#issuecomment-726503350
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bumped my package to 2.2.0, but it's still running on Elixir 1.10, because it complained about `import_config` statements with Elixir 1.11 despite my config file not containing any (probably caused by https://github.com/elixir-lang/elixir/commit/b2270699e13556cd10164350109cf30796497356). 
It might be problematic to upstream my source-built package, because it relies on some unmaintained Elixir tooling that hasn't made its way to nixpkgs for a reason: For example it currently uses builtins.fetchGit, which will not work on Hydra. Someone would need to change mix2nix to prefetch the Git repositories, insert the hash into mix.nix and use fetchgit instead of builtins.fetchGit. 
I'd be happy to make changes and take care of updating the Pleroma package in the future, but I'm not able to maintain the new Elixir tooling that would be required to add source-built Pleroma.
