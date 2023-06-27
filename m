From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] janusgraph: use upstream binary scripts
Date: Tue, 27 Jun 2023 14:04:01 +0000
Message-ID: <237644.c1609577260@nixpkgs.nixlore.dev>
In-Reply-To: <237644@nixpkgs.nixlore.dev>
References: <237644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237644#issuecomment-1609577260
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO it is still preferable to use upstream scripts instead of writing a custom one. In this case, the required binaries are quite common.

I added a test to check for missing  binaries.

 If we want to add a NixOS service, we still have to create a wrapper for the script, and makes more sense to do it in the package, since we have access to the script in the `src`. Currently, the script is not part of the derivation outputs, and a future NixOS service needs to call `fetchzip` again.
