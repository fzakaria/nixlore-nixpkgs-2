From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nnn fails to install on darwin (MacOS) because of archivemount dependency
Date: Sun, 18 Apr 2021 15:53:36 +0000
Message-ID: <119728.c822013865@nixpkgs.nixlore.dev>
In-Reply-To: <119728@nixpkgs.nixlore.dev>
References: <119728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119728#issuecomment-822013865
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, that wasn't enough. I overlooked that archivemount was only a part of [recently introduced dependencies](https://github.com/NixOS/nixpkgs/commit/5c3a1c28086b8d4f1443fb39d6c4bd26e2e2c7a6). For the latest nnn to build on Darwin, the vlock dependency would have to be disabled.

Moreover, the dependencies that were added are command line utilities that nnn can optionally use if installed. As these are command line utilities that users would typically choose to explicitly install if needed, I think it's enough to let nnn pick up the available commands from `PATH` at runtime rather than having the nnn package depend on them. Or maybe introduce an option (e.g., `withExtraTools`) to include those dependencies.
