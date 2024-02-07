From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: point fetch-deps at module's deps file by default
Date: Wed, 07 Feb 2024 06:09:55 +0000
Message-ID: <218849.c1931355385@nixpkgs.nixlore.dev>
In-Reply-To: <218849@nixpkgs.nixlore.dev>
References: <218849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218849#issuecomment-1931355385
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the initialization workflow where `nugetDeps = null`. It will now always raise the error that nugetDeps is not defined if you try to run the `.fetch-deps` introducing a chicken egg problem.

Maybe just revert for now? @Atemu
