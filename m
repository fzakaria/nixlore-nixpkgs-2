From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Wed, 27 Sep 2023 19:18:54 +0000
Message-ID: <256417.rc1339097217@nixpkgs.nixlore.dev>
In-Reply-To: <256417.patch.704452f29cc6@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.patch.704452f29cc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1339097217
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -278,4 +281,115 @@ If a directory does not recursively contain any file, it is omitted from the sto
> [...]
> +      trace: /home/user/src/myProject
> +      trace: - Makefile (regular)
> +      trace: - src (all files in directory)
> +      trace: - tests
> +      trace:   - run.sh (regular)
> +      null
> +  */
> +  trace =

I'm not fully sure why we'd need two functions that are implemented very similarly. While I understand that one may have these two use cases
- `trace {} <some-file-set-i-want-to-look-at> <value-i-actually-need>`
- `traceVal {} <file-set-to-look-at-and-continue-using>`

it sounds exotic enough to expect users to just wrap that in `seq` if they want the trace early:
```nix
rec {
  myfiles = ./foo;
  moarFiles = seq (trace {} myfiles) (union myFiles` ../bar);
}
```
The current version of `trace` would be really trivial to have, no?
```nix
{
  seqTrace = config: fileset: seq (trace config fileset) (x: x);
}
```
But I don't see what you'd even need that for. At least I find way more likely to throw in `trace {}` if I want to see the result of my fileset operations.
