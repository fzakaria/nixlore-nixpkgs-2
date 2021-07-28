From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Wed, 28 Jul 2021 10:44:52 +0000
Message-ID: <116578.c888209615@nixpkgs.nixlore.dev>
In-Reply-To: <116578@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#issuecomment-888209615
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a new option `withNpmAndGcc` which might be controversial. Essentially, node-red needs access to NPM and GCC at runtime in order to do its own package management, there is no real solution to this problem in Nix at this time, so I thought I'd add this option in order to make the program work as it's designed to be used for the time being. Would appreciate any comments. It might for example be more sensible to have a `node-red_withNpmAndGcc` rather than to have it be an option in the service, for example.

In addition, I've also added a NixOS Test which can be build like `nix build -f nixos/tests/node-red.nix -L` if you were in the root of the Nixpkgs git repo.
