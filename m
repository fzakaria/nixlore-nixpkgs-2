From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Wed, 23 Dec 2020 19:50:47 +0000
Message-ID: <101071.c750448681@nixpkgs.nixlore.dev>
In-Reply-To: <101071@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#issuecomment-750448681
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I basically merged it because it was clear that nobody cared enough about this, but now I have no idea how to check Hydra-safety of this…

@7c6f434c This is the command that was used to check Hydra compliance in the intro of this PR; it may take several hours depending on your computer, mainly because it evaluates a lot of Nix expressions.
```
hydra-eval-jobs -I . nixos/release-combined.nix --option allow-import-from-derivation false --verbose
```
