From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: lib.{collect',flattenAttrs}
Date: Thu, 27 Jun 2024 21:40:00 +0000
Message-ID: <221608.rc1657844436@nixpkgs.nixlore.dev>
In-Reply-To: <221608.patch.d65b3968a0a1@nixpkgs.nixlore.dev>
References: <221608@nixpkgs.nixlore.dev> <221608.patch.d65b3968a0a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221608#discussion_r1657844436
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -564,6 +564,115 @@ runTests {
> [...]
> +      (_: _: true)
> +      (path: value: { inherit path value; })
> +      attrs;
> +    expected = [
> +      { path = [ ]; value = attrs; }
> +    ];
> +  };
> +

What would you expect:
```nix
collect' (_: v: !isAttrs v) (path: value: { inherit path value; }) { a = 1; b = {}; }
```
