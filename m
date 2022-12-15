From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 15 Dec 2022 10:39:21 +0000
Message-ID: <205190.rc1049480383@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1218950063@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1218950063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1049480383
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/normalise.nix b/lib/path/tests/normalise.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +      # Only try normalising it twice if the first normalisation succeeded
> +      twiceRes = builtins.tryEval (normalise onceRes.value);
> +      twice = lib.optional onceRes.success {
> +        name = onceRes.value;
> +        value = if twiceRes.success then twiceRes.value else "";
> +      };
> +    in once ++ twice

```suggestion
      tryTwice = builtins.tryEval (normalise tryOnce.value);
      twice = tryOnce.success {
        name = tryOnce.value;
        value = if tryTwice.success then tryTwice.value else "";
      };
    # Only try normalising it twice if the first normalisation succeeded
    in once ++ lib.optional tryOnce.success twice
```

Putting the comment closer to the optional value makes it a bit clearer (to me) what's happening where and why.
