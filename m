From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Tue, 04 Jan 2022 11:05:23 +0000
Message-ID: <153386.c1004715841@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#issuecomment-1004715841
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strong :-1:. We switched to `-source` to avoid the same source tree having different names when fetched via different mechanisms, or via different branches/tags (see https://github.com/NixOS/nix/issues/904, https://github.com/NixOS/nix/commit/65b5f177b5fbb1b0778ede047a13a3cee9c59cfe, https://github.com/NixOS/nixpkgs/commit/c3255fe8ec326d2c8fe9462d49ed83aa64d3e68f). Going back to computed names also harms content-addressability, which given all the recent work on CAS is exactly what we *don't* want.

If we do switch, it has to be done in a consistent way across the Nix ecosystem, e.g. Nix's builtin fetchers should use the same naming convention.
