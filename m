From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Sun, 23 Jul 2023 03:47:01 +0000
Message-ID: <241558.rc1271376191@nixpkgs.nixlore.dev>
In-Reply-To: <241558.rc1271175196@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.rc1271175196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1271376191
X-GitHub-Login: happysalada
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

IMO this is too related to nix to matter upstream.
How about we keep this as is, and if for some reason this doesn't work anymore, we just disable the tests until someone has time to look into this.
Since there are quite a lot of packages depending on gradio, would you rather 
- disable the tests until we confirm with upstream if they are interested in this or not.
- leave this as is for now and disable the tests if there is a failure related to this.
