From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] 1password: add shell completion
Date: Mon, 18 Jan 2021 18:37:15 +0000
Message-ID: <102268.rc559743125@nixpkgs.nixlore.dev>
In-Reply-To: <102268.patch.63b5f821d1c5@nixpkgs.nixlore.dev>
References: <102268@nixpkgs.nixlore.dev> <102268.patch.63b5f821d1c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102268#discussion_r559743125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
> @@ -30,9 +32,17 @@ stdenv.mkDerivation rec {
> [...]
> +    installShellCompletion --bash --name op ./op.bash
> +    installShellCompletion --zsh --name _op ./op.zsh
> +  '';
> +
>    dontStrip = stdenv.isDarwin;
>  
> -  nativeBuildInputs = stdenv.lib.optionals stdenv.isLinux [ autoPatchelfHook ];
> +  nativeBuildInputs = [ installShellFiles ] ++ stdenv.lib.optionals stdenv.isLinux [ autoPatchelfHook ];

```suggestion
  nativeBuildInputs = [ installShellFiles ] ++ lib.optionals stdenv.isLinux [ autoPatchelfHook ];
```
