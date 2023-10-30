From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Mon, 30 Oct 2023 20:29:09 +0000
Message-ID: <257100.rc1376766350@nixpkgs.nixlore.dev>
In-Reply-To: <257100.patch.ede5720a0dde@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.patch.ede5720a0dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1376766350
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/__flake-version-info.nix b/lib/__flake-version-info.nix
> @@ -0,0 +1,17 @@
> [...]
> +finalLib: prevLib: # lib overlay
> +
> +{
> +  trivial = prevLib.trivial // {
> +    versionSuffix =
> +      ".${finalLib.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
> +    version = finalLib.trivial.release + finalLib.trivial.versionSuffix;
> +    revisionWithDefault = default: self.rev or default;

This is partially duplicated code and is not very re-usable. Instead we can add attributes like these to proper `lib.trivial`:
- `lib.trivial.lastModifiedDate` (no `lastModified` since now Flakes always provide `lastModifiedDate`), defaulting to `null`.
- `lib.trivial.revision` (maybe also a `shortRev`, but not necessary since it can easily be computed), defaulting to what `revisionWithDefault` currently defaults to.

Then there's no need to have any implementation here, because it can be moved to the original definitions for `versionSuffix` and `revisionWithDefault`. You will have to remove the `rec` from `lib/trivial.nix` though in order for `version` to be updated correctly.

Then this here can just be

```nix
{
  lastModifiedDate = self.lastModifiedDate;
  revision = self.rev;
}
```

This also allows us to test and document this functionality in `lib/tests`, which I really think should be done.
