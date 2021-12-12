From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-emulators/kitty: Fix ShellCheck lints
Date: Sun, 12 Dec 2021 19:40:22 +0000
Message-ID: <148947.c991957960@nixpkgs.nixlore.dev>
In-Reply-To: <148947@nixpkgs.nixlore.dev>
References: <148947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148947#issuecomment-991957960
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Adding shellcheck as a dependency everywhere will eventually disrupt that workflow due to to many rebuilds, etc.
> 
> I don't really understand why this shouldn't be part of a review/CI process. In theory, we'll only need to check this once when a PR is filed with the build scripts, right?

That sounds like an excellent compromise. The vast majority of variable substitutions in embedded shell scripts are just paths or very simple strings, so there's probably a low chance of any reasonable configuration change to introduce a lint to a dependent script.

How would you get to the  various phase scripts from the outside, though? Are they all part of the output?
