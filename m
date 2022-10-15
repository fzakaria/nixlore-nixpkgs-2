From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitsign: 0.3.1 -> 0.3.2
Date: Sat, 15 Oct 2022 16:22:13 +0000
Message-ID: <195551.rc996326070@nixpkgs.nixlore.dev>
In-Reply-To: <195551.rc996112764@nixpkgs.nixlore.dev>
References: <195551@nixpkgs.nixlore.dev> <195551.rc996112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195551#discussion_r996326070
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gitsign/default.nix b/pkgs/tools/security/gitsign/default.nix
> @@ -1,19 +1,28 @@
> [...]
> +
> +  buildInputs = [ gitMinimal ];
> +  nativeBuildInputs = [ makeWrapper ];
>  
>    ldflags = [ "-s" "-w" "-buildid=" "-X github.com/sigstore/gitsign/pkg/version.gitVersion=${version}" ];
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/gitsign --prefix PATH : ${lib.makeBinPath [ gitMinimal ]}

> Git is only a runtime dependency, not a build time. Rebuild of Git leads to a rebuild of package gitsign.

I'm not really sure to see how this is an issue? The docs seems to say `buildInputs` is the appropriate for dependencies used at run-time

https://github.com/NixOS/nixpkgs/blob/83b198a2083774844962c854f811538323f9f7b1/doc/stdenv/stdenv.chapter.md?plain=1#L220

Existing tools around Git also uses `makeWrapper`, see for example [`git-secret`](https://github.com/NixOS/nixpkgs/blob/83b198a2083774844962c854f811538323f9f7b1/pkgs/applications/version-management/git-and-tools/git-secret/default.nix#L20), [ `git-octopus`](https://github.com/NixOS/nixpkgs/blob/83b198a2083774844962c854f811538323f9f7b1/pkgs/applications/version-management/git-and-tools/git-octopus/default.nix#L16) or [`git-crypt`](https://github.com/NixOS/nixpkgs/blob/83b198a2083774844962c854f811538323f9f7b1/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix#L47). This approach does not seem that uncommon.

> Git and Nvim are interactive user tools not libraries. When a user want to use Git, the user has to install it anyway.

Git also has "plumbing" commands that are stable and can be used in scripts.

If we do not have Git in our runtime dependencies it also means that doing thing like checking that calling `gitsign` will end with an error:
```
$ nix-shell --pure -p gitsign --run 'gitsign --version'
error reading config: exec: "git": executable file not found in $PATH:
```
I'm not sure this something we want.

For the `gitsign` binary itself yes it is unlikely we end up in a situation where we do not have `git` in on the PATH. For things like [`gitsign-attest`](https://github.com/sigstore/gitsign/tree/main/cmd/gitsign-attest#usage) it is less obvious: I could see myself generating the SBOM of one of my app and call `gitsign-attest` in a script that does not have `git`.

> When we wrap scripts in gitsign, did we found all parts to wrap? If we missed one, then it is hard to find a possible issue.

Well, I have been able to sign my commit with it so at least the base feature is working.
It is also the only usage of `os/exec` they do in their codebase so yes I am fairly confident we found everything.

Also I am not sure to see how this is specific to `gitsign`, do not we have the same potential issues for anything calling another executable?
For Go code this could probably be improved by doing some static analysis but this is likely to consume quite a lot of resources and I would not be surprised if it generated too much false alarms to be useful.
