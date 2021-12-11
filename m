From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Sat, 11 Dec 2021 18:09:22 +0000
Message-ID: <147077.rc767179098@nixpkgs.nixlore.dev>
In-Reply-To: <147077.patch.85003ecdbb11@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev> <147077.patch.85003ecdbb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#discussion_r767179098
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -761,4 +761,143 @@ runTests {
> [...]
> +    };
> +    expected = {
> +      a.b = 1;
> +      a.x = 1;
> +    };
> +  };
> +
> +  # If an attribute doesn't exist, it is treated as if it did with a value of {}

This is too arbitrary for my taste at least.
How about adding `setWhenMissing` next to `update` to handle this case?
