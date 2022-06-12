From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: mark insecure
Date: Sun, 12 Jun 2022 16:34:02 +0000
Message-ID: <177362.rc895204369@nixpkgs.nixlore.dev>
In-Reply-To: <177362.rc895149711@nixpkgs.nixlore.dev>
References: <177362@nixpkgs.nixlore.dev> <177362.rc895149711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177362#discussion_r895204369
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/conan/default.nix b/pkgs/development/tools/build-managers/conan/default.nix
> @@ -31,6 +31,11 @@ let newPython = python3.override {
>        disabledTests = [
>          "test_ec_verify_should_return_false_if_signature_invalid"
>        ];
> +      meta = oldAttrs.meta // {

Makes the code too complicated and the overridden expression is unlikely to ever set `meta.knownVulnerabilities`.
