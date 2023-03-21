From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: Adjust Go tags to dynamically link against sqlite
Date: Tue, 21 Mar 2023 13:38:47 +0000
Message-ID: <222339.rc1143390854@nixpkgs.nixlore.dev>
In-Reply-To: <222339.patch.27e04d8d6621@nixpkgs.nixlore.dev>
References: <222339@nixpkgs.nixlore.dev> <222339.patch.27e04d8d6621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222339#discussion_r1143390854
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/1_23/default.nix b/pkgs/applications/networking/cluster/k3s/1_23/default.nix
> @@ -174,11 +175,15 @@ let
> [...]
> +    buildInputs = [ libseccomp sqlite.dev ];
>  
>      subPackages = [ "cmd/server" ];
>      ldflags = versionldflags;
>  
> +    preBuild = ''
> +      export GOFLAGS="-tags=libsqlite3,linux $GOFLAGS"
> +    '';

Should be able to use `tags` here instead.

```suggestion
    tags = [ "libsqlite3" "linux" ];
```
