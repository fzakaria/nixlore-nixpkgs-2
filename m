From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.1.15 -> 2.1.40 (fixes #112849) [DRAFT for others to pick up]
Date: Sat, 27 Nov 2021 04:37:31 +0000
Message-ID: <112921.c980500855@nixpkgs.nixlore.dev>
In-Reply-To: <112921@nixpkgs.nixlore.dev>
References: <112921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112921#issuecomment-980500855
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samm81 you can use one of the upstream entrypoints (shell scripts in the top directory and under `scripts`).
Actually, this is a Bazel build, so you need to have Bazel available.
You can see the build commands by reading the upstream entrypoints.

There is no Nix-compliant entry point for the reason I mentioned. Bazel will perform the necessary Nix invocations on its own through the Tweag rules, therefore it needs to be run outside of a Nix builder (for now).
