From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Mon, 24 Jul 2023 15:24:26 +0000
Message-ID: <241558.rc1272419500@nixpkgs.nixlore.dev>
In-Reply-To: <241558.rc1271175196@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.rc1271175196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1272419500
X-GitHub-Login: SuperSandro2000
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

If the usecase comes up, we can always move the implementation into a hook but I am not fully convinced that this is necessary here.

What's the problem with upstreaming this and adding a marker to skip network tests? We just have a build environment without internet access but we would still like to run as many tests as possible.
