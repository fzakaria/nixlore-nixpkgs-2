From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] php: bump packages
Date: Sat, 24 Dec 2022 13:14:01 +0000
Message-ID: <207092.rc1056820660@nixpkgs.nixlore.dev>
In-Reply-To: <207092.rc1054694854@nixpkgs.nixlore.dev>
References: <207092@nixpkgs.nixlore.dev> <207092.rc1054694854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207092#discussion_r1056820660
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/box/default.nix b/pkgs/development/php-packages/box/default.nix
> @@ -29,5 +29,6 @@ mkDerivation {
>      license = licenses.mit;
>      homepage = "https://github.com/box-project/box";
>      maintainers = with maintainers; [ jtojnar ] ++ teams.php.members;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];

Yup, I've been feeling there's a space for something like this. Various things we see include:

 - Places where we use pre-built webapp assets in otherwise-source packages because it's painful to assemble ourselves. I was tempted at one point to call these `minifiedSource` but I'm not sure if that's broad enough.
 - Packages like `sqlite` where we use source that has been pre-processed to a single bundled source file.
 - If we want to take it to extremes, many packages we download as "release" source archives (as opposed to raw copies of the repo) have had their autotools run and may have had some of their repo's directories removed, rearranged or augmented.

I've wondered if some of these could be classified as something like `preprocessedSource`?

The question I guess we've got to ask ourselves is "why do we care?". And I think once we're talking about different _levels_ of build-from-source, of all the concerns we have about source provenance there are really just two remaining:

 - Patchability. It's usually _possible_ with pre-processed source, but not much fun and will require manual patch mangling at the very least.
 - Inspectability. While something we consider to be a "source" is usually readable to some degree, it's not always easy to verify that what you're working with truly corresponds to the original unadulterated source.

I certainly don't want to hold up a real code-changing PR with our navel-gazing though, so what *I* would do in cases like this for now is *not* mark them as anything non-source but leave a comment making them easy to find if/when we do decide to introduce a more fitting classification.

If you're concerned about grabbing a tarball that includes native binaries which you don't use, I sometimes make a show of going in and deleting them in a `prePatch` (`postUnpack`?) hook and then explicitly marking the source provenance as `fromSource` to show you _have_ thought about this.
