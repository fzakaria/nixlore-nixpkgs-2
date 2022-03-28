From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-vscode-marketplace, nix-prefetch-openvsx: init at 0.1.0
Date: Mon, 28 Mar 2022 11:59:24 +0000
Message-ID: <161369.rc836349601@nixpkgs.nixlore.dev>
In-Reply-To: <161369.r923029990@nixpkgs.nixlore.dev>
References: <161369@nixpkgs.nixlore.dev> <161369.r923029990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161369#discussion_r836349601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-registries/openvsx/nix-prefetch-openvsx/nix-prefetch-openvsx b/pkgs/misc/vscode-registries/openvsx/nix-prefetch-openvsx/nix-prefetch-openvsx
> @@ -0,0 +1,241 @@
> [...]
> +done
> +
> +if [[ "${#NONFLAG_ARGS[@]}" -lt 2 ]]; then
> +    fail "Expect PUBLISHER and NAME"
> +fi
> +PUBLISHER="${NONFLAG_ARGS[0]}"
> +NAME="${NONFLAG_ARGS[1]}"
> +if [[ "${#NONFLAG_ARGS[@]}" -lt 3 ]] || [[ -z "${NONFLAG_ARGS[2]}" ]]; then

```suggestion
if [[ "${#NONFLAG_ARGS[@]}" -lt 3 || -z "${NONFLAG_ARGS[2]}" ]]; then
```
