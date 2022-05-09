From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Mon, 09 May 2022 22:09:18 +0000
Message-ID: <172136.c1121632910@nixpkgs.nixlore.dev>
In-Reply-To: <172136@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#issuecomment-1121632910
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I saw that too. The failure seems to be on `compareVersions` with error `cannot compare a list with a list`. What does it mean? It works locally.
> > 
> > 
> > I think you are comparing two lists instead of two strings. ofborg evals everything at the same time, while you are locally most likely only evaling one thing at the time.
> 
> Yes, I am comparing two lists, but that seems okay:
> 
> ```
> $ nix repl
> Welcome to Nix 2.6.1. Type :? for help.
> 
> nix-repl> [12 3 1] > [13 0 0]
> false
> 
> nix-repl> [13 1 0] > [13 0 0] 
> true
> ```

Nevermind, I switched to `compareLists` from `lists.nix`.
