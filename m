From: "estebank" <estebank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: allow all lints
Date: Wed, 28 May 2025 16:16:36 +0000
Message-ID: <225938.c2916907824@nixpkgs.nixlore.dev>
In-Reply-To: <225938@nixpkgs.nixlore.dev>
References: <225938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225938#issuecomment-2916907824
X-GitHub-Login: estebank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amongst some people in the Rust side, we've had discussions about annotating lints with metadata on which version they were introduced/most recently significantly modified, and then providing a way to cap lints in a version aware way. This would allow a project to say "deny *all* lints *that existed on rust 1.90* (but hard cap any lints introduced after that to warn only)". I believe this feature would work for your usecase. Sadly, I don't think I've filed an MCP/RFC for this yet and don't know how quickly the feature could be stabilized. If someone is interested on doing the work, I can help by mentoring through the process of proposing and implementing it.
