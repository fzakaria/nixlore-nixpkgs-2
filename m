From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cylp: init at 0.91.4
Date: Mon, 10 Jan 2022 14:58:39 +0000
Message-ID: <154026.rc781266350@nixpkgs.nixlore.dev>
In-Reply-To: <154026.rc780708569@nixpkgs.nixlore.dev>
References: <154026@nixpkgs.nixlore.dev> <154026.rc780708569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154026#discussion_r781266350
X-GitHub-Login: AndersonTorres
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

Well, just to be sure, leave a small comment summarizing the reason why this test is disabled, including some advice like 'revert this when upstream fixes the issue'
