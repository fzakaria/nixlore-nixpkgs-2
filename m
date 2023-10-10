From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Tue, 10 Oct 2023 10:03:33 +0000
Message-ID: <257100.rc1352075369@nixpkgs.nixlore.dev>
In-Reply-To: <257100.patch.b96ba988d670@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.patch.b96ba988d670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1352075369
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -9,24 +9,31 @@
> [...]
> +      libVersionInfoOverlay = finalLib: prevLib: {
> +        trivial = prevLib.trivial // {
> +          versionSuffix =
> +            ".${finalLib.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
> +          version = finalLib.trivial.release + finalLib.trivial.versionSuffix;
> +          revisionWithDefault = default: self.rev or default;
> +        };
> +      };

This logic should also apply to the `lib/flake.nix` flake, or ideally be moved.
