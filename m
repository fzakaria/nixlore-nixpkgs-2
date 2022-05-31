From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] prometheus-dmarc-exporter: don't use poetry2nix
Date: Tue, 31 May 2022 22:33:27 +0000
Message-ID: <174804.rc886179524@nixpkgs.nixlore.dev>
In-Reply-To: <174804@nixpkgs.nixlore.dev>
References: <174804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174804#discussion_r886179524
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dmarc-metrics-exporter/default.nix b/pkgs/development/python-modules/dmarc-metrics-exporter/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +, xsdata
> +, aiohttp
> +, pytest-asyncio
> +, pytestCheckHook
> +, requests
> +}:
> +
> +buildPythonPackage rec {

Wouldn't `buildPythonApplication` and tracking it outside of pythonPackages be more suitable? It's an application after all.
