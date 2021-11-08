From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: init at 1.62.0
Date: Mon, 08 Nov 2021 09:20:12 +0000
Message-ID: <145012.rc744534183@nixpkgs.nixlore.dev>
In-Reply-To: <145012.patch.7ff8f9ab3660@nixpkgs.nixlore.dev>
References: <145012@nixpkgs.nixlore.dev> <145012.patch.7ff8f9ab3660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145012#discussion_r744534183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
> @@ -0,0 +1,183 @@
> [...]
> +  # native bindings
> +  nodeSources = runCommand "node-sources" {} ''
> +    tar --no-same-owner --no-same-permissions -xf ${nodejs.src}
> +    mv node-* $out
> +  '';
> +
> +  nativeBuildInputs = [
> +    nodejs yarn' python pkg-config zip makeWrapper git rsync jq moreutils

```suggestion
    nodejs yarn' python3 pkg-config zip makeWrapper git rsync jq moreutils
```
