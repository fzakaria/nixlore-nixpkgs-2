From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cylp: init at 0.91.4
Date: Sat, 08 Jan 2022 22:05:39 +0000
Message-ID: <154026.rc780712033@nixpkgs.nixlore.dev>
In-Reply-To: <154026.rc780708569@nixpkgs.nixlore.dev>
References: <154026@nixpkgs.nixlore.dev> <154026.rc780708569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154026#discussion_r780712033
X-GitHub-Login: rmcgibbo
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

I should have left more comments related to that URL, but the URL is relevant because this commit removed the branchAndBound function, and every test in that files calls the branchAndBound function.

Thus, unfortunately this particular test is _obviously_ broken because upstream due to the missing. I have verified that the functionality for solving MIPS does in fact work. Do you want me to add one of my own tests? I don't love the situation either. Upstream doesn't really run the tests on CI or anything -- they're a bit neglected.
