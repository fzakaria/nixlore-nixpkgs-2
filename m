From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: reusable assertions
Date: Mon, 20 Oct 2025 15:26:52 +0000
Message-ID: <207187.rc2445352920@nixpkgs.nixlore.dev>
In-Reply-To: <207187.patch.82bc82d67d17@nixpkgs.nixlore.dev>
References: <207187@nixpkgs.nixlore.dev> <207187.patch.82bc82d67d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207187#discussion_r2445352920
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/assertions.nix b/nixos/modules/misc/assertions.nix
> @@ -31,8 +47,27 @@
> [...]
> +      val:
> +      let
> +        failedAssertions = map (x: x.message) (filter (x: !x.assertion) config.assertions);
> +      in
> +      if failedAssertions != [ ] then
> +        throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"
> +      else
> +        showWarnings config.warnings val;

By returning a function, we allow the warnings to be printed more than once.
If, instead, we make `assertAndWarn` print immediately and not return a function, then we can print warnings just once.
