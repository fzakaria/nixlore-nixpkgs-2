From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages: etc
Date: Thu, 15 Jul 2021 14:52:19 +0000
Message-ID: <116690.rc670537844@nixpkgs.nixlore.dev>
In-Reply-To: <116690.patch.08e1d7ba076a@nixpkgs.nixlore.dev>
References: <116690@nixpkgs.nixlore.dev> <116690.patch.08e1d7ba076a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116690#discussion_r670537844
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/coq.section.md b/doc/languages-frameworks/coq.section.md
> @@ -13,14 +13,18 @@ The Coq derivation is overridable through the `coq.override overrides`, where ov
> [...]
> +  * if it is a string of the form `branch`, `owner:branch` or `owner@repo:branch` then it tries to download the `branch` of owner `owner` for a project of the name `repo`, and the `version` attribute of the resulting derivation is set to `"999"` (to ensure it is greater than any version, use `version` below if you want to change that). If `owner` or `repo` is not provided (i.e. if the `owner:` or `owner@repo:` prefix is missing), it defaults to the original `owner` and the original `repo` of the package (see below),
> +  * if it is a string of the form `"#N"`, and the domain is github, then it tries to download the current head of the pull request `#N` from github, and the `version` attribute of the resulting derivation is set to `"999"` (to ensure it is greater than any version, use `version` below if you want to change that),
> +  * if `null` then `version` is used with the same semantics
> +* `version` (optional, defaults to `null`),
> +  * if `origin` is not `null`, it is used to set the final derivation `version`,
> +  * if `origin` is `null`, it is used exactly in the same way as `origin`, for backward compatibility reasons. This is discouraged and you will get a warning, unless the provided `version` matches exactly the computed one, which happens only when using a specific release,
> +  * if both `origin` and `version` are null, then `defaultVersion` is used.
> +* `defaultVersion` (optional): Coq libraries may be compatible with some specific versions of Coq only. The `defaultVersion` attribute is used when no `version` or `origin` is provided (or if `version = origin = null`) to select the version of the library to use by default, depending on the context. This selection will mainly depend on a `coq` version number but also possibly on other packages versions (e.g. `mathcomp`). If its value ends up to be `null`, the package is marked for removal in end-user `coqPackages` attribute set.

Note that one could be set to `null` and the other not provided.

```suggestion
* `defaultVersion` (optional): Coq libraries may be compatible with some specific versions of Coq only. The `defaultVersion` attribute is used when `version` or `origin` are not provided (or set to `null`) to select the version of the library to use by default, depending on the context. This selection will mainly depend on a `coq` version number but also possibly on other packages versions (e.g. `mathcomp`). If its value ends up to be `null`, the package is marked for removal in end-user `coqPackages` attribute set.
```
