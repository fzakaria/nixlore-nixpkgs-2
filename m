From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.opentelemetry: unified the source code
Date: Mon, 24 Jul 2023 21:16:26 +0000
Message-ID: <245210.rc1272764293@nixpkgs.nixlore.dev>
In-Reply-To: <245210.patch.24ea314e2dc5@nixpkgs.nixlore.dev>
References: <245210@nixpkgs.nixlore.dev> <245210.patch.24ea314e2dc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245210#discussion_r1272764293
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-common/default.nix b/pkgs/development/python-modules/opentelemetry-exporter-otlp-proto-common/default.nix
> @@ -1,26 +1,20 @@
> [...]
>  , opentelemetry-sdk
>  , opentelemetry-test-utils
>  , pytestCheckHook
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage {
> +  inherit (opentelemetry-api) version src;

Ah I see!
