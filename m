From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathics: init at 1.1.1
Date: Sat, 09 Jan 2021 19:01:17 +0000
Message-ID: <107652.rc554460612@nixpkgs.nixlore.dev>
In-Reply-To: <107652.rc554459173@nixpkgs.nixlore.dev>
References: <107652@nixpkgs.nixlore.dev> <107652.rc554459173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107652#discussion_r554460612
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathics/default.nix b/pkgs/applications/science/math/mathics/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      SANDBOX=true python mathics/test.py --keep-going
> +      for manage in $(find $out -name manage.py); do
> +        chmod +x $manage
> +        wrapProgram $manage --set PYTHONPATH "$PYTHONPATH:${pythonEnv}/${pythonEnv.sitePackages}"
> +      done
> +    '';
> +
> +    disabled = !isPy3k;

This is python 3 only software.
