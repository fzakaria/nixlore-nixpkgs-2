From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guix: init at 1.4.0
Date: Fri, 04 Aug 2023 12:21:27 +0000
Message-ID: <246975.c1665522398@nixpkgs.nixlore.dev>
In-Reply-To: <246975@nixpkgs.nixlore.dev>
References: <246975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246975#issuecomment-1665522398
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking over it, my time would probably be best spent getting some of the guile packages in nixpkgs.

Ideally `buildGuileModule` would be imported first (which I elaborate why later) so you don't have to do more work but you could do that if you want.

> Perhaps adding https://github.com/foo-dogsquared/nix-overlay-guix/blob/master/pkgs/guile/build-guile-module.nix?

As for `buildGuileModule`, I envision a restructuring of Guile modules in nixpkgs similar to Python and Lua modules where you can get modules from different versions of the interpreters (for example, `python310Packages.click`, `python37Packages.click`). The reasoning being Guix requiring Guile v3.0.0 (and later versions). I haven't got around to implement that yet. I could upstream this function first and gradually build on it, though.

That said, this should definitely go through a discussion with the community before implementing it. I'll make a mental note to file an issue later (or tomorrow) about this.
