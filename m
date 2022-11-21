From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] austin, austin-python, austin-tui: init
Date: Mon, 21 Nov 2022 20:06:05 +0000
Message-ID: <198825.rc1028471352@nixpkgs.nixlore.dev>
In-Reply-To: <198825.rc1027039129@nixpkgs.nixlore.dev>
References: <198825@nixpkgs.nixlore.dev> <198825.rc1027039129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198825#discussion_r1028471352
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/austin-python/default.nix b/pkgs/development/python-modules/austin-python/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  pythonRelaxDeps = [ "protobuf" ];
> +
> +  disabledTests = [
> +    # With the way we patch austin-python to find austin (from the Nix store
> +    # instead of $PATH) the tests always find a proper austin binary, causing
> +    # them to fail. This is fine, it just means the error condition this is
> +    # trying to test cannot happen with Nix.

I find this less readable, and this loses nuance that I intended to document:

- The path to the austin binary is hardcoded *by our patching*
- The tests always fail *but it's expected and understood to not be a problem*
