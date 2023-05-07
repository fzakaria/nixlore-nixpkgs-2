From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: Move dynamic libraries for grammar parsers into lib/
Date: Sun, 07 May 2023 21:32:29 +0000
Message-ID: <230547.c1537545156@nixpkgs.nixlore.dev>
In-Reply-To: <230547@nixpkgs.nixlore.dev>
References: <230547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230547#issuecomment-1537545156
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly the whole build infrastructure in `pkgs/development/tools/parsing/tree-sitter/grammar.nix` (or even that `build.sh` from emacs that I was depending on at one point) seems kind of bizarre to me. It seems to me that we should be generating bindings for every language or usage context that we wish to support from the (JSON) grammar definition in a uniform way rather than that hoping that each project commits generated binding code in the structure that we expect.
