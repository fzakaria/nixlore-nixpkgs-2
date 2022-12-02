From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: add hint about lib.fakeSha256 to go section
Date: Fri, 02 Dec 2022 21:10:41 +0000
Message-ID: <204132.rc1038537164@nixpkgs.nixlore.dev>
In-Reply-To: <204132.patch.36a47d6b9ab3@nixpkgs.nixlore.dev>
References: <204132@nixpkgs.nixlore.dev> <204132.patch.36a47d6b9ab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204132#discussion_r1038537164
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -11,7 +11,8 @@ The function `buildGoModule` builds Go programs managed with Go modules. It buil
>  
>  In the following is an example expression using `buildGoModule`, the following arguments are of special significance to the function:
>  
> -- `vendorHash`: is the hash of the output of the intermediate fetcher derivation. `vendorHash` can also take `null` as an input. When `null` is used as a value, rather than fetching the dependencies and vendoring them, we use the vendoring included within the source repo. If you'd like to not have to update this field on dependency changes, run `go mod vendor` in your source repo and set `vendorHash = null;`
> +- `vendorHash`: is the hash of the output of the intermediate fetcher derivation. `vendorHash` can also take `null` as an input. When `null` is used as a value, rather than fetching the dependencies and vendoring them, we use the vendoring included within the source repo. If you'd like to not have to update this field on dependency changes, run `go mod vendor` in your source repo and set `vendorHash = null;`  
> +  (On first run, you can set it to `lib.fakeSha256` and run the build to see the actual hash)

There is a section in the manual where it is explained why and when to use which hash placeholder. It would be great if you link to that here, if you find time.

Otherwise, here's a suggestion for more brevity and accessibility (not everyone can see):

```suggestion
  To obtain the actual hash, set `vendorHash = lib.fakeSha256;` and run the build.
```
