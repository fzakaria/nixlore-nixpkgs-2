From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins: removed phony dependencies attribute
Date: Tue, 30 Mar 2021 10:22:28 +0000
Message-ID: <118034.rc603971608@nixpkgs.nixlore.dev>
In-Reply-To: <118034.patch.74407651cfdd@nixpkgs.nixlore.dev>
References: <118034@nixpkgs.nixlore.dev> <118034.patch.74407651cfdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118034#discussion_r603971608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -156,7 +152,15 @@ in rec {
> [...]
>      };
> -    dependencies = [ pkgs.gawk ];
> +    nativeBuildInputs = [pkgs.makeWrapper];
> +    postInstall = ''
> +      for f in config.sh tmux-fingers.sh setup-fingers-mode-bindings.sh; do
> +      wrapProgram $target/scripts/$f \
> +        --prefix PATH : ${with pkgs; lib.makeBinPath (
> +          [gawk] ++ lib.optionals stdenv.isDarwin [reattach-to-user-namespace]

```suggestion
          [ gawk ] ++ lib.optionals stdenv.isDarwin [ reattach-to-user-namespace ]
```
