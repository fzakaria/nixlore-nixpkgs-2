From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupyter-console: expose as a tool for launching kernels
Date: Thu, 27 Jul 2023 19:23:52 +0000
Message-ID: <245340.rc1276731256@nixpkgs.nixlore.dev>
In-Reply-To: <245340.patch.0342a5194b62@nixpkgs.nixlore.dev>
References: <245340@nixpkgs.nixlore.dev> <245340.patch.0342a5194b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245340#discussion_r1276731256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter/console.nix b/pkgs/applications/editors/jupyter/console.nix
> @@ -0,0 +1,43 @@
> [...]
> +    in
> +      (python3.buildEnv.override {
> +        extraLibs = [python3.pkgs.jupyter_console];
> +        makeWrapperArgs = [
> +          "--set" "JUPYTER_PATH" "${jupyterPath}"
> +        ] ++ lib.optionals (kernel != null) [
> +          "--add-flags" "--kernel"
> +          "--add-flags" kernel

```suggestion
          "--set JUPYTER_PATH ${jupyterPath}"
        ] ++ lib.optionals (kernel != null) [
          "--add-flags --kernel"
          "--add-flags ${kernel}"
```
we currently resplit this anyway
