From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prism-model-checker: init at 4.8.1
Date: Sat, 16 Nov 2024 20:49:05 +0000
Message-ID: <237540.rc1845237047@nixpkgs.nixlore.dev>
In-Reply-To: <237540.patch.8bddbe02c523@nixpkgs.nixlore.dev>
References: <237540@nixpkgs.nixlore.dev> <237540.patch.8bddbe02c523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237540#discussion_r1845237047
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prism-model-checker/package.nix b/pkgs/by-name/pr/prism-model-checker/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  lib,
> +  stdenv,
> +  prism-model-checker-unwrapped,
> +  java,
> +  symlinkJoin,
> +  makeWrapper,
> +}:
> +symlinkJoin {

```
├── etc
│   ├── icons
│   │   ├── p128.png -> /nix/store/fp6kyxf5cyxlsqm6mcpxqf777b6gqzxg-prism-model-checker-unwrapped-4.8.1/etc/icons/p128.png
│   │   ├── p16.png -> /nix/store/fp6kyxf5cyxlsqm6mcpxqf777b6gqzxg-prism-model-checker-unwrapped-4.8.1/etc/icons/p16.png
│   │   ├── p24.png -> /nix/store/fp6kyxf5cyxlsqm6mcpxqf777b6gqzxg-prism-model-checker-unwrapped-4.8.1/etc/icons/p24.png
│   │   ├── p256.png -> /nix/store/fp6kyxf5cyxlsqm6mcpxqf777b6gqzxg-prism-model-checker-unwrapped-4.8.1/etc/icons/p256.png
│   │   ├── p32.png -> /nix/store/fp6kyxf5cyxlsqm6mcpxqf777b6gqzxg-prism-model-checker-unwrapped-4.8.1/etc/icons/p32.png
│   │   ├── p48.png -> /nix/store/fp6kyxf5cyxlsqm6mcpxqf777b6gqzxg-prism-model-checker-unwrapped-4.8.1/etc/icons/p48.png
│   │   ├── p64.png -> /nix/store/fp6kyxf5cyxlsqm6mcpxqf777b6gqzxg-prism-model-checker-unwrapped-4.8.1/etc/icons/p64.png
│   │   └── prism.ico -> /nix/store/fp6kyxf5cyxlsqm6mcpxqf777b6gqzxg-prism-model-checker-unwrapped-4.8.1/etc/icons/prism.ico
```
should be in `share/icons`
There are some other files in /etc that should not be there (README.txt, prism.tex, tests, ...)

Also, do we really need the whole `classes` directory? Isn't it included in one of the jars?
