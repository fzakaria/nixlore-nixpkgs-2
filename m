From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Sun, 23 Jul 2023 21:58:51 +0000
Message-ID: <241558.rc1271563941@nixpkgs.nixlore.dev>
In-Reply-To: <241558.rc1271175196@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.rc1271175196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1271563941
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -0,0 +1,204 @@
> [...]
> +            if isinstance(exc, FileNotFoundError):
> +              tr.outcome, tr.wasxfail = 'skipped', "reason: Pypi dist bad."
> +        return tr
> +    '';
> +  in ''
> +    export HOME=$TMPDIR
> +    cat ${conftestSkipNetworkErrors} >> test/conftest.py
> +  '';

In the prior pr I discussed generalizing this into a pytestCheckHook-esqe hook. The sentiment then was first pushing through this pr
