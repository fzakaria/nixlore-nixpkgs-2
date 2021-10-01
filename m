From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rstudio: 1.2.5042 -> 1.4.1717
Date: Fri, 01 Oct 2021 09:47:53 +0000
Message-ID: <139887.rc720106731@nixpkgs.nixlore.dev>
In-Reply-To: <139887@nixpkgs.nixlore.dev>
References: <139887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139887#discussion_r720106731
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/update.sh b/pkgs/applications/editors/rstudio/update.sh
> @@ -0,0 +1,18 @@
> [...]
> +nix-update rstudio
> +
> +rstudioVer="$(nix-build -A rstudio.version --no-out-link)"
> +
> +packageJSON="https://raw.githubusercontent.com/rstudio/rstudio/${rstudioVer}/src/gwt/panmirror/src/editor/package.json"
> +yarnLock="https://raw.githubusercontent.com/rstudio/rstudio/${rstudioVer}/src/gwt/panmirror/src/editor/yarn.lock"
> +
> +curl packageJSON > $nixpkgsTop/pkgs/applications/editors/rstudio/package.json

```suggestion
curl --silent "$packageJSON" -o $dirname/package.json
```
