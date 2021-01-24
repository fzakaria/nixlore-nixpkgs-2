From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_kakounePlugins:_use_vim=E2=80=99s_update.py_scr?= =?utf-8?q?ipt_to_generate_plugins?=
Date: Sun, 24 Jan 2021 20:07:57 +0000
Message-ID: <108363.rc563342772@nixpkgs.nixlore.dev>
In-Reply-To: <108363.rc563321861@nixpkgs.nixlore.dev>
References: <108363@nixpkgs.nixlore.dev> <108363.rc563321861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108363#discussion_r563342772
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix b/pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +        runHook postInstall
> +      '';
> +    });
> +
> +  buildKakounePluginFrom2Nix = attrs: buildKakounePlugin ({
> +    buildPhase = ":";
> +    configurePhase =":";

I tried setting it to either `true` or `false`, but none of the works. Some plugins (e.g. [connect-kak](https://github.com/alexherbo2/connect.kak)) have a Makefile in the repository which then gets executed and fails.
Setting it to `"true"` seems to work. I left it unchanged at `":"`, which is consistent with the vim plugins.
Thank you for the reviews!
