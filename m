From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: init at 15.1.1
Date: Sat, 18 Mar 2023 03:49:33 +0000
Message-ID: <194942.rc1140923216@nixpkgs.nixlore.dev>
In-Reply-To: <194942.patch.0c8d67f641b1@nixpkgs.nixlore.dev>
References: <194942@nixpkgs.nixlore.dev> <194942.patch.0c8d67f641b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194942#discussion_r1140923216
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +      It can be used interactively or invoked in scripts. The balena CLI builds on the balena API
> +      and the balena SDK, and can also be directly imported in Node.js applications.
> +    '';
> +    homepage = "https://github.com/balena-io/balena-cli";
> +    changelog = "https://github.com/balena-io/balena-cli/blob/v${version}/CHANGELOG.md";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.kalebpace ];
> +    platforms = with platforms; linux ++ darwin ++ cygwin ++ windows;

It doesn't work.
[As I have documented another day](https://github.com/atorres1985-contrib/nixpkgs/commit/451dfa6d84586b5cb83e6a7254689dff66b4523a), `with` is not distributive in relation to `++`: 

https://github.com/pikajude/nixpkgs/commit/eea78e554e03906524f87406bb3a17d5c5264029


```suggestion
    platforms = platforms.linux ++ platforms.darwin ++ platforms.cygwin ++ platforms.windows;
```
