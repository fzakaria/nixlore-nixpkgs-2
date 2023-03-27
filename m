From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envoy: 1.25.1 -> 1.25.3
Date: Mon, 27 Mar 2023 14:53:14 +0000
Message-ID: <223069.c1485263684@nixpkgs.nixlore.dev>
In-Reply-To: <223069@nixpkgs.nixlore.dev>
References: <223069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223069#issuecomment-1485263684
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah - if the FOD is differing on the deps hash that usually means that they've changed something in their build system that generates non-determinism. There's a huge chunk of logic in the envoy derivation to try to find and remove all of it but it doesn't always work.

Unfortunately our current setup for buildBazelPackage is a bit fragile, but it's unclear how we could do much better as it stands.
