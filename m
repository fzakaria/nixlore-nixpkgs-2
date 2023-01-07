From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaufkauflist: init at 1.0.0
Date: Sat, 07 Jan 2023 23:04:58 +0000
Message-ID: <208964.r1239705662@nixpkgs.nixlore.dev>
In-Reply-To: <208964@nixpkgs.nixlore.dev>
References: <208964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208964#pullrequestreview-1239705662
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A few things:

1. This currently doesn't work on anything other than x86_64-linux due to [this npm bug](https://github.com/npm/cli/issues/4828). It works on OfBorg on Darwin because the sandbox isn't enabled on those builders, allowing network access. To fix this, set `ESBUILD_BINARY_PATH = "${lib.getExe buildPackages.esbuild}`.
2. You should expose the PocketBase schema somewhere, I'd say.
