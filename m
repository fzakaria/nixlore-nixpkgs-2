From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry-plugin-up: init at 0.2.1
Date: Tue, 17 Jan 2023 15:58:22 +0000
Message-ID: <211231.rc1072392565@nixpkgs.nixlore.dev>
In-Reply-To: <211231.patch.2c9610255b28@nixpkgs.nixlore.dev>
References: <211231@nixpkgs.nixlore.dev> <211231.patch.2c9610255b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211231#discussion_r1072392565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
> @@ -3,122 +3,158 @@
> [...]
> +    ] ++ lib.optionals (stdenv.isDarwin) [
> +      xattr
> +    ] ++ lib.optionals (pythonOlder "3.11") [
> +      tomli
> +    ] ++ lib.optionals (pythonOlder "3.10") [
> +      importlib-metadata
> +    ] ++ lib.optionals (pythonOlder "3.8") [
> +      backports-cached-property

We can remove that, we no longer support 3.8
