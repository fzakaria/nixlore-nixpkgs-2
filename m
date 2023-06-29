From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage fails to build git dependencies
Date: Thu, 29 Jun 2023 01:15:39 +0000
Message-ID: <240243.c1612297740@nixpkgs.nixlore.dev>
In-Reply-To: <240243@nixpkgs.nixlore.dev>
References: <240243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240243#issuecomment-1612297740
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at it, I think your best options here are to either 1) bug upstream at https://github.com/isaacs/cliui to add a package-lock.json, 2) bug upstream to publish to npm registry (so that way it can be downloaded as a dep pre-built), or 3) patch out the build scripts from cliui package and manually run `tsc` yourself on that dep
