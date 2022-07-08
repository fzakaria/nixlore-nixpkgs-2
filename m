From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Fri, 08 Jul 2022 01:00:16 +0000
Message-ID: <180469.rc916379250@nixpkgs.nixlore.dev>
In-Reply-To: <180469.patch.a38534259cbd@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.patch.a38534259cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r916379250
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  postPatch = ''
> +    rm -r internal/server/public_html
> +    tar -C internal/server -xzf ${webUiStatic}
> +  '';
> +
> +  subPackages = [ "cmd/authelia" ];
> +
> +  ldflags = let p = "github.com/authelia/authelia/v${lib.versions.major version}/internal/utils"; in [

```suggestion
  ldflags = let 
    p = "github.com/authelia/authelia/v${lib.versions.major version}/internal/utils"; 
  in [
```
