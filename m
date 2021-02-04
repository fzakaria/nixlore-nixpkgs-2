From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [A rather critical bugfix] fetchzip: fix `extraPostFetch` concatenation
Date: Thu, 04 Feb 2021 16:10:30 +0000
Message-ID: <111932.c773423334@nixpkgs.nixlore.dev>
In-Reply-To: <111932@nixpkgs.nixlore.dev>
References: <111932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111932#issuecomment-773423334
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl That's originally what I thought too, but it seems like permissions are stripped by the builder and not Nix. Since fetchzip uses fetchurl's builder that doesn't strip permissions, we get this error if we don't strip the write permissions for certain zip files:
```
suspicious ownership or permission on '/nix/store/z9xkxr9vx8vpw6abdbqb7fm4f9lbvdfk-source'; rejecting this build output
