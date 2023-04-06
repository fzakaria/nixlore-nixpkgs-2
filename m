From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats: consistent comment support
Date: Thu, 06 Apr 2023 14:33:23 +0000
Message-ID: <224456.rc1159883733@nixpkgs.nixlore.dev>
In-Reply-To: <224456.patch.3a7967dfa1f4@nixpkgs.nixlore.dev>
References: <224456@nixpkgs.nixlore.dev> <224456.patch.3a7967dfa1f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224456#discussion_r1159883733
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -60,14 +65,20 @@ rec {
> [...]
> +  yaml = {
> +    comment ? "Generated with Nix",
> +    ...
> +  }: {
>  
> -    generate = name: value: pkgs.callPackage ({ runCommand, remarshal }: runCommand name {
> +    generate = let
> +      addComment = lib.optionalString (comment != null) "echo ${lib.escapeShellArg (addCommentPrefix "#" comment)} > $out";

Instead of doing this at evaluation time, I think it would be better to push it to build time inside the derivation, this way we don't increase evaluation time. In `lib` code this wouldn't be possible because you can't use `pkgs`, but here we can!

To do this, just pass `inherit comment` to the derivation arguments (might need some `null` handling though), set `passAsFile = [ "comment" ]`, then use `${pkgs.moreutils}/bin/ts '# ' "$commentFile" > $out` to do the prepending of `# `.

And side benefit: The comment can refer to derivations without causing IFD.

Same for the other formats if possible. In fact it would be ideal if all computation happens at build time, so that these generators are mostly free to use regarding evaluation time.
