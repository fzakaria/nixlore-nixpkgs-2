From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Tue, 03 Nov 2020 23:12:01 +0000
Message-ID: <99968.c721422525@nixpkgs.nixlore.dev>
In-Reply-To: <99968@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#issuecomment-721422525
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The . in `vscode.fhs` kind of implies that `fhs` is an attribute of `vscode` and the only attributes I'd expect under a derivation are mkDerivation arguments and other implementation details. I think the two variants should be on the same level.  

My proposal would be either: Add a `vscode-fhs` package or switch vscode over to FHS by default and provide -unwrapped.

In both cases there should be an explanation why there are two packages and what makes them different from another in one of the desciprions so that it shows up in a package search. Many users will have no idea what -unwrapped or -fhs stand for and may be confused which they should choose (first hand experience).
