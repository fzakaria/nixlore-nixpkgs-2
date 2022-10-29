From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: INI format doesn't support nested sections
Date: Sat, 29 Oct 2022 18:36:45 +0000
Message-ID: <197598.c1295931063@nixpkgs.nixlore.dev>
In-Reply-To: <197598@nixpkgs.nixlore.dev>
References: <197598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197598#issuecomment-1295931063
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funnily enough, it turns out there's already an implementation of this behavior in nixpkgs, because lib.generators.toGitINI uses nested attributes, so it does some mangling before calling toINI: https://github.com/NixOS/nixpkgs/blob/master/lib/generators.nix#L217

This could be as simple as moving this behavior to toINI itself and updating tests.
