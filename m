From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.bokeh: Build from source & enable tests
Date: Thu, 09 Feb 2023 00:25:11 +0000
Message-ID: <215406.rc1100828778@nixpkgs.nixlore.dev>
In-Reply-To: <215406.patch.cbf2b11d36f4@nixpkgs.nixlore.dev>
References: <215406@nixpkgs.nixlore.dev> <215406.patch.cbf2b11d36f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215406#discussion_r1100828778
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bokeh/default.nix b/pkgs/development/python-modules/bokeh/default.nix
> @@ -51,55 +96,102 @@ buildPythonPackage rec {
> [...]
> +    # FileNotFoundError: [Errno 2] No such file or directory: '/build/source/tests/unit/bokeh/embed/latex_label/dist/latex_label.js
> +    # FileNotFoundError: [Errno 2] No such file or directory: '/build/source/tests/unit/bokeh/embed/ext_package_no_main/dist/ext_package_no_main.js'
> +    "test_with_CDN_resources"
> +    "test_with_INLINE_resources"
> +    # selenium.common.exceptions.TimeoutException: Message: Failed to read marionette port
> +    "test_issue_11694"
> +    "test_bkroot_added_to_target"
> +    "test_includes_hidden_glyphs_by_default"

Basically these exceptions are creeping up towards the end. I can't see what causes them.
