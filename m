From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker-buildx: init at 0.5.1
Date: Tue, 22 Dec 2020 23:23:02 +0000
Message-ID: <107302.rc547554158@nixpkgs.nixlore.dev>
In-Reply-To: <107302.patch.deb0d298a255@nixpkgs.nixlore.dev>
References: <107302@nixpkgs.nixlore.dev> <107302.patch.deb0d298a255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107302#discussion_r547554158
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -136,7 +137,8 @@ rec {
>        patchShebangs .
>        substituteInPlace ./components/engine/hack/make.sh                   --replace libsystemd-journal libsystemd
>        substituteInPlace ./components/engine/daemon/logger/journald/read.go --replace libsystemd-journal libsystemd
> -    '';
> +    '' + optionalString (buildxSupport) (''
> +      substituteInPlace ./components/cli/cli-plugins/manager/manager_unix.go --replace /usr/libexec/docker/cli-plugins '' + (stdenv.lib.strings.makeSearchPathOutput "bin" "libexec/docker/cli-plugins" [docker-buildx]));

```suggestion
    '' + optionalString buildxSupport ''
      substituteInPlace ./components/cli/cli-plugins/manager/manager_unix.go --replace /usr/libexec/docker/cli-plugins \
          ${lib.strings.makeSearchPathOutput "bin" "libexec/docker/cli-plugins" [docker-buildx]}
    '';
```
