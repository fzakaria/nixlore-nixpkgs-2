From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Introduce BuildFHSUserEnv with Bubblewrap as an alternative to chrootenv
Date: Mon, 17 Aug 2020 06:33:47 +0000
Message-ID: <94442.rc471257957@nixpkgs.nixlore.dev>
In-Reply-To: <94442@nixpkgs.nixlore.dev>
References: <94442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94442#discussion_r471257957
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bw/default.nix b/pkgs/build-support/build-fhs-userenv-bw/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +  (map (file: "--ro-bind-try /etc/${file} /etc/${file}") files);
> +
> +  init = run: writeShellScriptBin "${name}-init" ''
> +    source /etc/profile
> +    exec ${run} "$@"
> +  '';
> +
> +  bwrap_cmd = { init_args ? "" }: ''

```suggestion
  bwrapCmd = { initArgs ? "" }: ''
```
