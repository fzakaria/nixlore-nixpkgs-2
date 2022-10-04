From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sile: Drop broken flag on Darwin
Date: Tue, 04 Oct 2022 08:48:18 +0000
Message-ID: <189582.c1266612955@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1266612955
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mysteriously, this only fails inside the `nix-build` / `nix-shell` environment, but otherwise just works?

This probably has to do with the order in which we monkey-patch those paths, also part of the build.

I would say dropping the selfcheck test entirely is reasonable. It is helpful in the upstream project's CI to make sure the build worked end-to-end, but in the context of the Nix build we can't really do and end to end check since the build isn't the end of the matter. Since anything we do to make the self check work will inherently just be a special patch for that operation, we're not really testing the final result anyway hence defeating the purpose.
