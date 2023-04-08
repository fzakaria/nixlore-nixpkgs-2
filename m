From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Sat, 08 Apr 2023 23:30:02 +0000
Message-ID: <221229.rc1161169710@nixpkgs.nixlore.dev>
In-Reply-To: <221229.rc1160332400@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev> <221229.rc1160332400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#discussion_r1161169710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -1,199 +1,264 @@
> [...]
> +    '';
> +
> +    installPhase = ''
> +      mv node_modules $out
> +    '';
> +  };
> +in
> +python39.pkgs.buildPythonApplication {

Usually we use python3 unless there is a good argument to use some older python. Python 3.8 also is not EOL yet but we do not actively test it anymore. I am not sure how sensitive anki is to python updates but if it works on python 3.10 we should maybe use python3 here.
