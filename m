From: "dmitriiStepanidenko" <dmitriiStepanidenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: buildBunModule
Date: Sat, 06 Sep 2025 18:19:28 +0000
Message-ID: <255890.c3262902806@nixpkgs.nixlore.dev>
In-Reply-To: <255890@nixpkgs.nixlore.dev>
References: <255890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255890#issuecomment-3262902806
X-GitHub-Login: dmitriiStepanidenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<del>@honnip sorry for disturbance. Can you replicate non deterministic ".cache" behavior under recent bun in nixpkgs-unstable? I try this on other package and bun don't even create ".cache" folder in node_modules ... Am I doing something wrong or something changed?</del>

Yes, it's mandatory to use "--no-cache" with bun install. And i don't understand what kind of black magic was pulled, but *in my case* "--no-cache" works only with "writableTmpDirAsHomeHook" in "nativeBuildInputs". I assume, that under the hood bun using /tmp, but it's too strange to be true.
