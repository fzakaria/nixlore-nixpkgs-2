From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hindsight: init at 2021.01.16
Date: Sat, 23 Jan 2021 19:25:41 +0000
Message-ID: <110620.rc563189482@nixpkgs.nixlore.dev>
In-Reply-To: <110620.patch.13526d8d58cb@nixpkgs.nixlore.dev>
References: <110620@nixpkgs.nixlore.dev> <110620.patch.13526d8d58cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110620#discussion_r563189482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hindsight/default.nix b/pkgs/development/tools/hindsight/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    ./install-js.sh --no-http
> +  '';
> +
> +  checkPhase = ''
> +    # XXX Upstream's tests are currently broken.
> +    # python -m unittest discover -s tests
> +
> +    ls $out/${python.sitePackages}/pyhindsight/static/web_modules >/dev/null || (echo "Javascript was not installed successfully." && exit 1)

```suggestion
    if [[ -d $out/${python.sitePackages}/pyhindsight/static/web_modules ]]; then
      echo "Javascript was not installed successfully."
      exit 1
    fi
```
