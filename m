From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sat, 13 Nov 2021 20:15:46 +0000
Message-ID: <133984.rc748761508@nixpkgs.nixlore.dev>
In-Reply-To: <133984.patch.2d0c6db4abae@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.patch.2d0c6db4abae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r748761508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/git.nix b/pkgs/applications/version-management/sourcehut/git.nix
> @@ -6,42 +6,109 @@
> [...]
> +
> +    # What follows is only to update go-redis,
> +    # and thus also using a patched srht-keys.
> +    # go.{mod,sum} could be patched directly but that would be less resilient
> +    # to changes from upstream, and thus harder to maintain the patching
> +    # while it hasn't been merged upstream.
> +
> +    overrideModAttrs = old: {

```suggestion
    overrideModAttrs = _: {
```
