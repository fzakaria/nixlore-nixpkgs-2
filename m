From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad cannot use nvcodec by default
Date: Thu, 01 Sep 2022 20:17:19 +0000
Message-ID: <189217.c1234736975@nixpkgs.nixlore.dev>
In-Reply-To: <189217@nixpkgs.nixlore.dev>
References: <189217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189217#issuecomment-1234736975
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see... My hesitation with adding CUDA into `/run/opengl-driver/lib` is two-fold
1. CUDA is a set of user-level libraries and utilities, so having it live next to drivers in a privileged directory is unusual. Furthermore, Nix already has well-established patterns for linking against user-level libraries between packages. Any deviation from those patterns must come from some overwhelming raison d'être.
2. Having two ways of accessing CUDA libraries -- one via standard nix derivation inputs, and a second via `/run/opengl-driver/lib` -- introduces complexity. In my experience, any time there are two ways to accomplish the same thing, there comes the inevitable ecosystem schism with some people choosing to do it one way, and others choosing to do it the other way. Inevitably, people start asking questions like "What is the correct way to do X?" and then we're stuck having to explain why multiple options exist and what the various tradeoffs are.

I don't want to stand in the way of making this change if this truly is a life-changing improvement, but I feel obligated to bring up the challenges that may lie ahead with a two-acceptable-solutions state of the world.
