From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ms-dotnettools.csharp: 1.23.2 -> 1.23.15
Date: Mon, 18 Oct 2021 13:46:34 +0000
Message-ID: <140559.rc730939000@nixpkgs.nixlore.dev>
In-Reply-To: <140559.patch.e05951134839@nixpkgs.nixlore.dev>
References: <140559@nixpkgs.nixlore.dev> <140559.patch.e05951134839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140559#discussion_r730939000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/_maintainers/update-bin-srcs-lib.sh b/pkgs/misc/vscode-extensions/_maintainers/update-bin-srcs-lib.sh
> @@ -106,14 +106,7 @@ formatExtRuntimeDeps() {
> [...]
> -.runtimeDependencies \
> -| map(select(.platforms[] | in({"linux": null}))) \
> -| map(select(.architectures[] | in({"x86_64": null}))) \
> -| .[] | {(.id + "-" + (.architectures[0]) + "-" + (.platforms[0])): \
> -{installPath, binaries, urls: [.url, .fallbackUrl]}}
> -EOF
> -)
> +  jqQuery='.runtimeDependencies | map(select(.platforms[] | in({"linux": null}))) | map(select(.architectures[] | in({"x86_64": null}))) | .[] | {(.id + "__" + (.architectures[0]) + "-" + (.platforms[0])): {installPath, binaries, urls: [.url, .fallbackUrl] | map(select(. != null))}}'

I think it was easier to understand how it was before your formatting change.
