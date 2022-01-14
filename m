From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: fix examples
Date: Fri, 14 Jan 2022 08:00:44 +0000
Message-ID: <154953.c1012893945@nixpkgs.nixlore.dev>
In-Reply-To: <154953@nixpkgs.nixlore.dev>
References: <154953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154953#issuecomment-1012893945
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the lib in these examples shouldn't be taken from pkgs but from a module argument; the module system also passes `lib` as an argument to each module. the firejail module (and indeed most documentation) assumes that modules are declared with at the `config, options, pkgs, lib` arguments. changing a few occurences here isn't a great solution, we should probably try to be more clear about which arguments documentation expects in modules instead.
