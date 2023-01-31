From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: build from source
Date: Tue, 31 Jan 2023 14:06:56 +0000
Message-ID: <212712.c1410416569@nixpkgs.nixlore.dev>
In-Reply-To: <212712@nixpkgs.nixlore.dev>
References: <212712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212712#issuecomment-1410416569
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@linyinfeng Hi! Thank you for the review. The error was a result of the NPM deps derivation being fixed-output, and my having it built and cached. I added a `postPatch` later, that being inherited into the NPM deps drv from the parent drv, causing the failure that was masked by the fixed-output.

To simplify, I’ve moved the `postPatch` commands into `buildPhase` to avoid them being added to the NPM deps drv as well. I’ve verified by nil-ing the `npmDepsHash` as well as explicit `--rebuild` for the NPM deps drv. See updates.
