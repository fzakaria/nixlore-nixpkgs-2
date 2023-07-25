From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: use a temporary file for reponse file
Date: Tue, 25 Jul 2023 11:52:44 +0000
Message-ID: <245282.c1649684514@nixpkgs.nixlore.dev>
In-Reply-To: <245282@nixpkgs.nixlore.dev>
References: <245282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245282#issuecomment-1649684514
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need to remove it?

When I was exploring solutions to the clang 16 issue, I tried leaving the temporary files around (with the idea they would be cleaned up when the whole build is cleaned up). Unfortunately, not every build is well-behaved. I found temporary response files in `/tmp` (e.g., while building GHC). I also expect it would be an issue for users with dev shells. `/tmp` is cleaned automatically on Darwin, but user-private temporary directories are not.

> Debugging failed sandboxed builds in Nix is notoriously difficult. Really the only reliable tool is `--keep-failed`, and we'd like to leave behind as much useful data as possible for diagnosis (since there's really no reliable way to get a shell inside the sandbox at the point of failure -- I've tried a lot of tools that claim to offer this and none of them really works robustly).

Given my work recently on the Darwin stdenv and having to fix the fallout of updating clang, I’m sympathetic to that. However, I don’t think the trade-offs are worth it. It’s usually been possible to debug interactively (e.g., source `env-vars` with `--keep-failed` or use `nix develop`), so I wouldn’t want to fill up users’ temporary directories with junk (especially since this is only going to be used on older systems, who may not have a lot of storage to start).
