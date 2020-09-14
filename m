From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2020-08-24 -> 2020-09-14 and some clean-up
Date: Mon, 14 Sep 2020 15:22:01 +0000
Message-ID: <97444.rc488017965@nixpkgs.nixlore.dev>
In-Reply-To: <97444.rc487914889@nixpkgs.nixlore.dev>
References: <97444@nixpkgs.nixlore.dev> <97444.rc487914889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97444#discussion_r488017965
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
> @@ -1,12 +1,18 @@
> [...]
> +    sha256 = "1yz3s40m4snw3h480cz562mbh5yrsqliynchra0wvyhajg9n8w0s";
> +    cargoSha256 = "08b41y8hnvm3yqiq6zs295nr4gx09r6p8fflrfyl35ihv67a7jwn";
> +
> +    patches = [
> +      # FIXME: Temporary fix for our rust 1.45.0 since rust-analyzer requires 1.46.0
> +      ./no-loop-in-const-fn.patch
> +      ./no-option-zip.patch
> +    ];

I'd expect most patches are supposed to be temporary workarounds, so it wouldn't be a problem as long as there's a comment explaining why they're necessary. If you want to make absolutely sure that you remove the patch when it's no longer needed, I guess you could do something like this:

```nix
  patches = with lib;
    if !versionAtLeast (getVersion rustPlatform.rust.rustc) "1.46.0" then [
      # FIXME: Temporary fix for our rust 1.45.0 since rust-analyzer requires 1.46.0
      ./no-loop-in-const-fn.patch
      ./no-option-zip.patch
    ] else warn "Some patches for ${pname} needs to be removed." [];
```
(edited, it was missing a `!`)

This would exclude the patches from the build and warn you about it once `rustc` reaches 1.46.0.

> You mean all about "how to build", yeah?

Yes.
