From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_kakounePlugins:_use_vim=E2=80=99s_update.py_scr?= =?utf-8?q?ipt_to_generate_plugins?=
Date: Sun, 24 Jan 2021 17:18:19 +0000
Message-ID: <108363.rc563322376@nixpkgs.nixlore.dev>
In-Reply-To: <108363.rc563321758@nixpkgs.nixlore.dev>
References: <108363@nixpkgs.nixlore.dev> <108363.rc563321758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108363#discussion_r563322376
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix b/pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix
> @@ -0,0 +1,35 @@
> [...]
> +    postInstall ? "",
> +    path ? lib.getName name,
> +    ...
> +  }:
> +    stdenv.mkDerivation (attrs // {
> +      name = namePrefix + name;
> +
> +      inherit unpackPhase configurePhase buildPhase preInstall postInstall;

also you may want to do `(lib.removeAttrs [ "namePrefix" ] attrs) //` and remove other values which aren't necessary for the underlying call to mkDerivation.
