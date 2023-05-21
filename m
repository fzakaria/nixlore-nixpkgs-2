From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv fails to run for paths with spaces
Date: Sun, 21 May 2023 11:12:35 +0000
Message-ID: <230651.c1556151484@nixpkgs.nixlore.dev>
In-Reply-To: <230651@nixpkgs.nixlore.dev>
References: <230651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230651#issuecomment-1556151484
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it turns out, runScript is not supposed to be escaped. That's up to the calling application, so nix-alien.

I'd be in favour of refactoring runScript to runCommand + runArgs but that's a discussion for a separate issue.
