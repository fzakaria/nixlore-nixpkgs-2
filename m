From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai: add python3Packages.wandb dependency
Date: Thu, 24 Feb 2022 22:51:55 +0000
Message-ID: <161725.rc814337128@nixpkgs.nixlore.dev>
In-Reply-To: <161725.r893094217@nixpkgs.nixlore.dev>
References: <161725@nixpkgs.nixlore.dev> <161725.r893094217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161725#discussion_r814337128
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
> @@ -24,10 +26,14 @@ buildPythonPackage rec {
>    disabledTests = [
>      # dns.exception.SyntaxError: protocol not found
>      "test_misc_good_WKS_text"
> +    # fails if IPv6 isn't available
> +    "test_resolver_override"

Do we need to remove this test? If I recall correctly this builds on hydra
