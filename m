From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix passing qt5 version to pythonInterpreters
Date: Sun, 22 Nov 2020 10:32:20 +0000
Message-ID: <98197.c731727212@nixpkgs.nixlore.dev>
In-Reply-To: <98197@nixpkgs.nixlore.dev>
References: <98197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98197#issuecomment-731727212
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was looking at the number of allocations in https://hydra.nixos.org/job/nixpkgs/trunk/metrics/metric/nix-env.qa.allocations and suspect that the use `pkgs.extend` bumped the evaluation size of 133MB.

Why does the chart end on Oct 8? If you know the allocation size after edac19f166f18c65a2aede398463b71f219ce3a6, you know if the `pkgs.extend` here can be responsible for the increase.

Nevertheless, `pkgs.extend` is probably the only way to consistently override package sets consistently in subscopes like `pythonInterpreters`, and `qt5` versions must be consistent in a scope.

**Edit:** The only way within the current fixed-point+scoping system.
