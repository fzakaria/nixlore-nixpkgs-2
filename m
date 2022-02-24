From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai: add python3Packages.wandb dependency
Date: Thu, 24 Feb 2022 23:10:01 +0000
Message-ID: <161725.rc814347873@nixpkgs.nixlore.dev>
In-Reply-To: <161725.rc814337128@nixpkgs.nixlore.dev>
References: <161725@nixpkgs.nixlore.dev> <161725.rc814337128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161725#discussion_r814347873
X-GitHub-Login: malob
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

You are correct that it does build on Hydra, but it won't build locally on my machine, since the network I'm on doesn't provide IPv6. So seems good to disable it in case people end up building locally.
