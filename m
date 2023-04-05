From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] singularity-tools: refactor and add definition-based image buider
Date: Wed, 05 Apr 2023 00:18:30 +0000
Message-ID: <224636.c1496759087@nixpkgs.nixlore.dev>
In-Reply-To: <224636@nixpkgs.nixlore.dev>
References: <224636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224636#issuecomment-1496759087
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing to consider is that many places have namespaces disabled so lighter alternatives are not possible.

What if we have user namespaces? `buildFHSUserEnvBubblewrap` are common, and there's a TODO by atemu in all-packages.nix about switching to `buildFHSUserEnv = buildFHSUserEnvBubblewrap` eventually.

posch's script is great, but it's a bit hacky as the neither Apptainer nor SingularityCE have published the specification about the image format. (Hand-made sandbox build also has similar problem.)
