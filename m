From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation.installPhase fails without a Makefile
Date: Fri, 06 Jan 2023 12:47:57 +0000
Message-ID: <208625.c1373579924@nixpkgs.nixlore.dev>
In-Reply-To: <208625@nixpkgs.nixlore.dev>
References: <208625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208625#issuecomment-1373579924
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we're on opposing ends here @tpwrules on whether the default action should be a `cp` or not. IMO the middle ground is either @Artturin's PR to make it consistent with the other phases and print a message saying it'll do nothing, or to add documentation and very clear error message stating a `Makefile` is missing and the `installPhase` attribute has not been overriden.

Either way, it's my staunch opinion that the current situation should not persist at it does right now:

 - A somewhat cryptic error message
 - Missing documentation
 - no suggestion on how to remedy the situation
