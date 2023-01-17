From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry-plugin-up: init at 0.2.1
Date: Tue, 17 Jan 2023 16:07:47 +0000
Message-ID: <211231.rc1072404131@nixpkgs.nixlore.dev>
In-Reply-To: <211231.patch.2c9610255b28@nixpkgs.nixlore.dev>
References: <211231@nixpkgs.nixlore.dev> <211231.patch.2c9610255b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211231#discussion_r1072404131
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/default.nix b/pkgs/tools/package-management/poetry/default.nix
> @@ -3,122 +3,158 @@
> [...]
> +
> +      inherit plugins;
> +      inherit (unwrapped) version meta;
> +
> +      passthru = {
> +        inherit unwrapped python;
> +        withPlugins = selector: let
> +          pluginsSet = python.pkgs.callPackage ./plugins {

You can use `import`
