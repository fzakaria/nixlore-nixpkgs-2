From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Fri, 08 Jul 2022 06:49:15 +0000
Message-ID: <180299.rc916513102@nixpkgs.nixlore.dev>
In-Reply-To: <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev> <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#discussion_r916513102
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    homepage = "https://bun.sh";
> +    changelog = "https://github.com/Jarred-Sumner/bun/releases/tag/bun-v${version}";
> +    description = "Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    longDescription = ''
> +      All in one fast & easy-to-use tool. Instead of 1,000 node_modules for development, you only need bun.
> +    '';
> +    license = licenses.mit;

Licence is MIT + some LGPL2 (not sure if 2Plus or 21Only or whatever) according to the readme due to some of the libs that are statically linked in


```suggestion
    license = licenses; [
      mit # bun core license
      lgpl2something_updateme # WebKit & X statically linked
    ];
```


Indentation and info is hard to get right on mobile 🥲
