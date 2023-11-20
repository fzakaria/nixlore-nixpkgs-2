From: "sergv" <sergv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Improve SDL setup hook
Date: Mon, 20 Nov 2023 22:27:11 +0000
Message-ID: <254465.c1819905208@nixpkgs.nixlore.dev>
In-Reply-To: <254465@nixpkgs.nixlore.dev>
References: <254465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254465#issuecomment-1819905208
X-GitHub-Login: sergv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point about packages with split dev, I didn't give them a thought before. However I'm probably missing something yet it seems they won't cause a problem: the SDL's setup hook initializes `SDL_PATH` and `SDL_LIB_PATH` variables which within nixpkgs are only consumed by the SDL itself (only mentioned in SDL's `find-headers.patch`).

As far as I understood from mentions of the environment variables the hook is intended to make packages like `SDL_image`, `SDL_mixer`, `SDL_ttf` or `SDL_gfx` found by the SDL. None of these packages have split dev. Only SDL itself uses split dev but it doesn't need to add itself to the environment variables sine it's the consumer of those variables.
