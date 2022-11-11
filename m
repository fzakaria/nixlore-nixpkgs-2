From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bbin: init at 0.1.4
Date: Fri, 11 Nov 2022 18:24:03 +0000
Message-ID: <200195.c1312045537@nixpkgs.nixlore.dev>
In-Reply-To: <200195@nixpkgs.nixlore.dev>
References: <200195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200195#issuecomment-1312045537
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the issue is that the check for whether `process/exec` is supported, happens at compile time and nixpkgs uses the babashka-standalone.jar from the babashka-releases, which used to be built with AdoptOpenJDK (it's built with GraalVM since https://github.com/babashka/babashka/commit/a5dec07279184355a7de0813ec19401667c75a14). So this should work without changes to this PR as soon as the next version gets released and packaged for nixpkgs.
