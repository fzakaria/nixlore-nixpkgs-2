From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis-desktop-manager: 0.9.1 -> 2022.5, rename to RESP.app
Date: Fri, 11 Nov 2022 10:39:04 +0000
Message-ID: <200557.rc1020098832@nixpkgs.nixlore.dev>
In-Reply-To: <200557.patch.9fee934b09e3@nixpkgs.nixlore.dev>
References: <200557@nixpkgs.nixlore.dev> <200557.patch.9fee934b09e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200557#discussion_r1020098832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/resp-app/default.nix b/pkgs/applications/misc/resp-app/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +      --replace 'which ccache' "false"
> +    substituteInPlace src/resp.pro \
> +      --replace 'target.files = $$DESTDIR/resp' "${placeholder "src"}/bin/linux/release/resp"
> +    substituteInPlace src/resp.pro \
> +      --replace '/opt/resp_app' "${placeholder "out"}"
> +    substituteInPlace src/resp.pro \
> +      --replace 'target.path = $$LINUX_INSTALL_PATH' 'target.path = $$LINUX_INSTALL_PATH/bin'
> +    substituteInPlace src/resp.pro \

```suggestion
      --replace 'which ccache' "false" \
      --replace 'target.files = $$DESTDIR/resp' "${placeholder "src"}/bin/linux/release/resp" \
      --replace '/opt/resp_app' "${placeholder "out"}" \
      --replace 'target.path = $$LINUX_INSTALL_PATH' 'target.path = $$LINUX_INSTALL_PATH/bin' \
```
