From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/strings.nix: add meson-related utilities
Date: Sun, 20 Nov 2022 23:17:57 +0000
Message-ID: <201413.rc1027371966@nixpkgs.nixlore.dev>
In-Reply-To: <201413.patch.762f0a599e0e@nixpkgs.nixlore.dev>
References: <201413@nixpkgs.nixlore.dev> <201413.patch.762f0a599e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201413#discussion_r1027371966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -661,6 +661,61 @@ rec {
> [...]
> +       mesonBool hardened true
> +       => "-Dhardened=true"
> +       mesonBool static false
> +       => "-Dstatic=false"
> +  */
> +  mesonBool = condition: flag:
> +    assert (isString condition);
> +    assert (isBool flag);

```suggestion
    assert (builtins.isBool flag);
```
