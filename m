From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Wed, 02 Mar 2022 20:23:53 +0000
Message-ID: <147077.rc818072272@nixpkgs.nixlore.dev>
In-Reply-To: <147077.rc767179098@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev> <147077.rc767179098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#discussion_r818072272
X-GitHub-Login: infinisil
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

I revisited this and determined that no such functionality is needed, because you can implement a fallback by just inserting another update beforehand. E.g. this example with your proposed `setWhenMissing`:

```nix
updateManyAttrPaths [
  {
    path = [ "a" ];
    update = old: old + "-updated";
    setWhenMissing = "missing";
  }
] {}
```

is equivalent to

```nix
updateManyAttrPaths [
  {
    path = [ "a" ];
    update = old: "missing";
  }
  {
    path = [ "a" ];
    update = old: old + "-updated";
  }
] {}
```
