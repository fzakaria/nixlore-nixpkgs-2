From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.black: 19.10b0 -> 20.8b1
Date: Thu, 27 Aug 2020 13:10:03 +0000
Message-ID: <96456.rc478406448@nixpkgs.nixlore.dev>
In-Reply-To: <96456.patch.2743e515a5a7@nixpkgs.nixlore.dev>
References: <96456@nixpkgs.nixlore.dev> <96456.patch.2743e515a5a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96456#discussion_r478406448
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -23,14 +23,19 @@ buildPythonPackage rec {
>  
>    # Don't know why these tests fails
>    # Disable test_expression_diff, because it fails on darwin

This might be a good time to switch to ``pytestCheckHook``. See https://github.com/NixOS/nixpkgs/blob/6770ab0771703b573a0a1c1f6c238352bebc9c31/doc/languages-frameworks/python.section.md#using-pytestcheckhook

This would allow flexible disabling of tests for darwin-only. Also setting LC_ALL or PATH could happen at ``preCheck``
