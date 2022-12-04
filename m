From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaiscr: init at unstable-2020-10-21
Date: Sun, 04 Dec 2022 15:26:08 +0000
Message-ID: <204375.rc1038988550@nixpkgs.nixlore.dev>
In-Reply-To: <204375.rc1038939889@nixpkgs.nixlore.dev>
References: <204375@nixpkgs.nixlore.dev> <204375.rc1038939889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204375#discussion_r1038988550
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kaiscr/default.nix b/pkgs/applications/video/kaiscr/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    cp kaiscr.py $out/bin/kaiscr
> +  '';
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    $out/bin/kaiscr -h
> +    runHook postCheck
> +  '';

There's no `--version` and I think it'd be misleading to `testVersion` on the `--help` when it'd be doing the same thing as this. I'll make it `--help` though.
