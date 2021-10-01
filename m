From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: init at 0.60
Date: Fri, 01 Oct 2021 02:17:57 +0000
Message-ID: <139453.rc719891968@nixpkgs.nixlore.dev>
In-Reply-To: <139453.patch.4acc1749db2c@nixpkgs.nixlore.dev>
References: <139453@nixpkgs.nixlore.dev> <139453.patch.4acc1749db2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139453#discussion_r719891968
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/got/default.nix b/pkgs/applications/version-management/got/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  buildInputs = [ openssl libuuid libmd zlib ncurses ];
> +
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    test "$(./got/got --version)" = '${pname} "${version}"'
> +  '';

```suggestion
  installCheckPhase = ''
    runHook preInstallCheck
    test "$($out/bin/got --version)" = '${pname} "${version}"'
    runHook postInstallCheck
  '';
```
