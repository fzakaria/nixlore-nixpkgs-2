From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators: add toTOML
Date: Wed, 10 Apr 2024 20:17:58 +0000
Message-ID: <243390.c2048366932@nixpkgs.nixlore.dev>
In-Reply-To: <243390@nixpkgs.nixlore.dev>
References: <243390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243390#issuecomment-2048366932
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the previous discussion, the consensus is that both eval-time and build-time generation have their pros and cons, and @infinisil you suggest to add a `evalTimeGenerator = true` options to `pkgs.formats`. The consensus is never about whether "generated config values as strings" is strictly neccessary or not.

IMHO, the need of eval-time TOML generation is real, and since we have not yet had a plan to deprecate `lib.generators`, the best place to implement eval-time TOML generation is `lib.generators.toTOML`, not `pkgs.formats.toml { evalTimeGenerator = true; }`.

Introducing `pkgs.formats.toml { evalTimeGenerator = true; }` but not deprecating `lib.generators` would result in inconsistant API in the code base, which is bad in my opinion.
