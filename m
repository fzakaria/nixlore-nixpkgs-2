From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] writeTextFile: support `preInstall`, `postInstall`, `doInstallCheck`, and `installCheckPhase` attributes via `derivationArgs`
Date: Thu, 18 Jan 2024 07:10:23 +0000
Message-ID: <243023.c1897923323@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023#issuecomment-1897923323
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (As @vcunat have mentioned, people expects `checkPhase` to come before `postInstall`.)

Hrm, really?  I don't... a lot of software can do `make test` without doing `make install`.

> Would it be possible if we just rename `checkPhase` to installCheckPhase

That would be a behavior change for anybody using `writeTextFile`, which is a lot of code (much of it outside nixpkgs)... not sure that's a great idea.

How about adding *both* `installCheckPhase` *and* `postInstall` as arguments to `writeTextFile`?
