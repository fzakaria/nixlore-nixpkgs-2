From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Tue, 04 Jan 2022 17:57:46 +0000
Message-ID: <153386.c1005044776@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#issuecomment-1005044776
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we do switch, it has to be done in a consistent way across the Nix ecosystem, e.g. Nix's builtin fetchers should use the same naming convention.

For tarballs, this would also require recomputing the sha256. That's likely to be 30k-40k changes.

```
$ rg "srcs? =" | wc -l
51505

[09:57:02] jon@jon-desktop /home/jon/projects/nixpkgs (avoid-fetchfromgithub-footgun)
$ rg "fetchFromGitHub" | wc -l
19537
```
