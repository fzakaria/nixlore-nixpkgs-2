From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Enable Qtile tests
Date: Fri, 11 Sep 2020 13:14:10 +0000
Message-ID: <93837.rc487036188@nixpkgs.nixlore.dev>
In-Reply-To: <93837.patch.4779dbaecdde@nixpkgs.nixlore.dev>
References: <93837@nixpkgs.nixlore.dev> <93837.patch.4779dbaecdde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93837#discussion_r487036188
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
> @@ -17,34 +26,60 @@ python37Packages.buildPythonApplication rec {
> [...]
>      wrapProgram $out/bin/qtile \
> -      --run 'export QTILE_WRAPPER=$0' \
> -      --run 'export QTILE_SAVED_PYTHONPATH=$PYTHONPATH' \
> -      --run 'export QTILE_SAVED_PATH=$PATH'
> +      --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
> +      --set QTILE_WRAPPER '$0' \
> +      --set QTILE_SAVED_PYTHONPATH '$PYTHONPATH' \
> +      --set QTILE_SAVED_PATH '$PATH'

Haven't built it locally, but I think there's double wrapping here. If I'm correct, could you please use `makeWrapperArgs`?
