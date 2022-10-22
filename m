From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cylp: init at 0.91.4
Date: Sat, 22 Oct 2022 14:20:50 +0000
Message-ID: <154026.rc1002493887@nixpkgs.nixlore.dev>
In-Reply-To: <154026.rc780708569@nixpkgs.nixlore.dev>
References: <154026@nixpkgs.nixlore.dev> <154026.rc780708569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154026#discussion_r1002493887
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cylp/default.nix b/pkgs/development/python-modules/cylp/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  preCheck = ''
> +    cd cylp/tests
> +    rm __init__.py
> +  '';
> +
> +  # https://github.com/coin-or/CyLP/commit/e5bab3cca81c0ad9886bcd8127923a436bcdaf9b
> +  disabledTestPaths = [
> +    "test_MIP.py"

Looks like upstream was just reminded of the issue in coin-or/CyLP#168.
It doesn't feel like they're going to fix this anytime soon unless someone provides them a new stimulus of some sort.
