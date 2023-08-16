From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {lcrq,librecast,lcsync}: init at {0.1.0, 0.7-RC3, 0.2.1}
Date: Wed, 16 Aug 2023 01:55:52 +0000
Message-ID: <248437.rc1295303401@nixpkgs.nixlore.dev>
In-Reply-To: <248437.patch.207412415270@nixpkgs.nixlore.dev>
References: <248437@nixpkgs.nixlore.dev> <248437.patch.207412415270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248437#discussion_r1295303401
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lcrq/default.nix b/pkgs/development/libraries/lcrq/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://codeberg.org/librecast/lcrq/src/tag/v${finalAttrs.version}/CHANGELOG.md";
> +    description = "Librecast RaptorQ library.";
> +    homepage = "https://librecast.net/lcrq.html";
> +    license = [ lib.licenses.gpl2 lib.licenses.gpl3 ];
> +    maintainers = with lib.maintainers; [ albertchae aynish DMills27 jasonodoom jleightcap ];
> +    platforms = lib.platforms.gnu;

We originally had `platforms.unix` but we ran into a compilation issue with `gcc` vs `clang` on darwin. Before this change we receive the below error:

```
> ld: unknown option: -soname
```

According to [this issue](https://github.com/CopernicaMarketingSoftware/PHP-CPP/issues/368#issuecomment-367825982) this is a known difference between clang+llvm and gcc. Is there a workaround or is it more appropriate to report to the project authors?
