From: "scop" <scop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Tue, 29 Dec 2020 10:21:48 +0000
Message-ID: <107768.c752025111@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-752025111
X-GitHub-Login: scop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * `TestService` - systemd is not accessible in build sandbox.

We address a related issue in our Alpine Linux test setup by [installing a canary package](https://github.com/scop/bash-completion/blob/31140530c4395b80f9925e5d5c007efd31e9ab08/install-packages.sh#L11) in the test root. I wonder if NixOS has anything besides systemd that could be used to trick it to work, e.g. legacy init scripts in `/etc/init.d` in any package?

If not, would be nice if we could detect and handle this case gracefully in the test suite. Or make this mockable.
