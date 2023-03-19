From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Sun, 19 Mar 2023 14:22:53 +0000
Message-ID: <180469.rc1141374662@nixpkgs.nixlore.dev>
In-Reply-To: <180469.patch.a38534259cbd@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.patch.a38534259cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1141374662
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  web = buildNpmPackage {
> +    inherit src version;
> +
> +    pname = "authelia-web";
> +    sourceRoot = "source/web";

```suggestion
    pname = "authelia-web";
    inherit version src;

    prePatch = ''
      cd web
    '';
```
