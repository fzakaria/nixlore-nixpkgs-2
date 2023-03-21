From: "chmod222" <chmod222@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: Adjust Go tags to dynamically link against sqlite
Date: Tue, 21 Mar 2023 13:26:21 +0000
Message-ID: <222339.rc1143371245@nixpkgs.nixlore.dev>
In-Reply-To: <222339.rc1143362886@nixpkgs.nixlore.dev>
References: <222339@nixpkgs.nixlore.dev> <222339.rc1143362886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222339#discussion_r1143371245
X-GitHub-Login: chmod222
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/1_23/default.nix b/pkgs/applications/networking/cluster/k3s/1_23/default.nix
> @@ -174,11 +175,15 @@ let
> [...]
> -    buildInputs = [ libseccomp ];
> +    buildInputs = [ libseccomp sqlite.dev ];
>  
>      subPackages = [ "cmd/server" ];
>      ldflags = versionldflags;
>  
> +    preBuild = ''
> +      export GOFLAGS="-tags=libsqlite3,linux $GOFLAGS"

As far as I can tell, the package isn't buildable on MacOS since it already depends on `libseccomp` and `util-linux` (both only available for aarch64-linux, i686-linux, x86_64-linux).

If my guess is wrong though, it should be easy to manipulate the GOFLAGS according to the target environment.
