From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroad: 0.0.23b -> 0.0.24b
Date: Sun, 28 Feb 2021 18:21:22 +0000
Message-ID: <114031.c787497026@nixpkgs.nixlore.dev>
In-Reply-To: <114031@nixpkgs.nixlore.dev>
References: <114031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114031#issuecomment-787497026
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The spidermonkey PR has since been merged (into staging). However it is not the exact same version that 0ad requires. Therefore I had to put in a little workaround to that. We are now building a new derivation of spidermonkey with a patched `src` attribute. Without this, we get compilation errors.

0ad also ships with this version of spidermonkey, however I would prefer the current way of doing it over building the shipped version of spidermonkey, because this way we do not need to redeclare all of spidermonkeys dependencies in this derivation.

Because spidermonkey has still not arrived in master, any automatic build will fail again. I am however removing the draft status of this, since the problem should resolve once it hits master.
