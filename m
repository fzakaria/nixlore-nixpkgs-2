From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Fri, 09 Dec 2022 09:01:15 +0000
Message-ID: <175649.rc1044227524@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.fda61e9066f5@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.fda61e9066f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r1044227524
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -990,6 +990,22 @@ Convenience function for `makeWrapper` that replaces `<\executable\>` with a wra
> [...]
> +
> +```bash
> +configureFlags="--disable-static"
> +prependToVar configureFlags --disable-dependency-tracking \
> +                            --enable-foo
> +echo $configureFlags
> +--disable-dependency-tracking --enable-foo --disable-static
> +```

It's not clear what's input and what's output here. As it stands, this is not a valid Bash script, as the last line will produce an error. I would recommend making the distinction semantically clear, like this:

````suggestion
```bash
configureFlags="--disable-static"
prependToVar configureFlags --disable-dependency-tracking --enable-foo
echo $configureFlags
```

    --disable-dependency-tracking --enable-foo --disable-static
````

But that approach is contested, and I don't think there is a clear resolution yet, see here: https://github.com/NixOS/nix/pull/7389

A possibly less controversial approach would be the following

````suggestion
```shellSession
$ configureFlags="--disable-static"
$ prependToVar configureFlags --disable-dependency-tracking --enable-foo
$ echo $configureFlags
--disable-dependency-tracking --enable-foo --disable-static
```
````

But that's really inconvenient to copy-paste for trying it out, because currently the manual rendering doesn't support automatically filtering out the shell prompt characters and the output lines from the selection.
