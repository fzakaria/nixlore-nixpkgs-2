From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teams: Adds Darwin
Date: Fri, 28 Jan 2022 07:30:49 +0000
Message-ID: <157006.c1023955878@nixpkgs.nixlore.dev>
In-Reply-To: <157006@nixpkgs.nixlore.dev>
References: <157006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157006#issuecomment-1023955878
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps the derivation could be split into `linux.nix` and `darwin.nix` since they are pretty much completely different apart from the version number and metadata?

I thought about this as well. But what do we actually gain? Instead of differentiating in the same file, we end up with three files:
- a default.nix that encapsulates the things that are the same (currently the `pname`, `version` and `meta`) and points to the `linux.nix` and `darwin.nix` respectively.
- darwin.nix
- linux.nix

Therefore I would prefer to keep it in one file. But maybe I am missing something. What do you think?
