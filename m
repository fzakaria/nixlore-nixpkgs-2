From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Sun, 09 Jul 2023 11:05:37 +0000
Message-ID: <242084.c1627682822@nixpkgs.nixlore.dev>
In-Reply-To: <242084@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#issuecomment-1627682822
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for those. I'll double check (and I guess I should add a test) that the quoting works both for systemd and the manage command now.

There's no quoting involved when setting up the systemd env, so this has always worked correctly.
As for the `manage` script, `escapeShellArg` is guaranteed to work. It's a common pattern in NixOS:
https://github.com/NixOS/nixpkgs/blob/189a0693299bb24597b2ba1a63932bdbcddbc872/lib/strings.nix#L482
