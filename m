From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovimUtils.makeNeovimConfig: add pathDependencies
Date: Thu, 08 Jan 2026 11:07:16 +0000
Message-ID: <208029.c3723363707@nixpkgs.nixlore.dev>
In-Reply-To: <208029@nixpkgs.nixlore.dev>
References: <208029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208029#issuecomment-3723363707
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this was made achievable via plugins `runtimeDeps` in another PR https://github.com/NixOS/nixpkgs/pull/358587 (was not available when this PR was created). `wrapNeovimUnstable` aggregates plugin runtime dependencies only, if a user wants to add new ones, it should add it to wrapperArgs of `wrapNeovimUnstable`.

@Frontear wrapNeovimUnstable is now documented at https://nixos.org/manual/nixpkgs/unstable/#neovim-custom-configuration . There are still a few problems to solve such as lua transitive dependencies (soon), how to expose lua config. There are many usecases (wrapped vs unwrapped in home-manager) and lack of typing in nix makes exposing/evoling the API hard. We try to maintain backwards compatibility as well since neovim is crucial to many people. We are getting there though.

> honestly a little inflexible.

What do you have in mind ?
