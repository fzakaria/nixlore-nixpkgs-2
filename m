From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/strings.nix: add meson-related utilities
Date: Sun, 20 Nov 2022 23:17:49 +0000
Message-ID: <201413.rc1027371954@nixpkgs.nixlore.dev>
In-Reply-To: <201413.patch.762f0a599e0e@nixpkgs.nixlore.dev>
References: <201413@nixpkgs.nixlore.dev> <201413.patch.762f0a599e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201413#discussion_r1027371954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -661,6 +661,61 @@ rec {
> [...]
> +       mesonEnable docs true
> +       => "-Ddocs=enabled"
> +       mesonEnable savage false
> +       => "-Dsavage=disabled"
> +  */
> +  mesonEnable = feature: flag:
> +    assert (isString feature);
> +    assert (isBool flag);

```suggestion
    assert (builtins.isBool flag);
```
