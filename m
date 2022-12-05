From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: add hint about lib.fakeSha256 to go section
Date: Mon, 05 Dec 2022 07:52:00 +0000
Message-ID: <204132.rc1039259549@nixpkgs.nixlore.dev>
In-Reply-To: <204132.patch.36a47d6b9ab3@nixpkgs.nixlore.dev>
References: <204132@nixpkgs.nixlore.dev> <204132.patch.36a47d6b9ab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204132#discussion_r1039259549
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -11,7 +11,13 @@ The function `buildGoModule` builds Go programs managed with Go modules. It buil
> [...]
> -- `vendorHash`: is the hash of the output of the intermediate fetcher derivation. `vendorHash` can also take `null` as an input. When `null` is used as a value, rather than fetching the dependencies and vendoring them, we use the vendoring included within the source repo. If you'd like to not have to update this field on dependency changes, run `go mod vendor` in your source repo and set `vendorHash = null;`
> +- `vendorHash`: is the hash of the output of the intermediate fetcher derivation.
> +
> +  `vendorHash` can also be set to `null`.
> +  In that case, rather than fetching the dependencies and vendoring them, the dependencies vendored in the source repo will be used.
> +
> +  To avoid updating this field when dependencies change, run `go mod vendor` in your source repo and set `vendorHash = null;`  
> +  To obtain the actual hash, set `vendorHash = lib.fakeSha256;` and run the build. ([more details here](https://nixos.org/manual/nixpkgs/stable/#sec-source-hashes))

```suggestion
  To obtain the actual hash, set `vendorHash = lib.fakeSha256;` and run the build ([more details here](https://nixos.org/manual/nixpkgs/stable/#sec-source-hashes)).
```
