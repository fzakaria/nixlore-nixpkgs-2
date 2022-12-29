From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nebula: don't run as root; add relay support
Date: Thu, 29 Dec 2022 15:11:28 +0000
Message-ID: <208189.rc1059005694@nixpkgs.nixlore.dev>
In-Reply-To: <208189.patch.9d649fd78c30@nixpkgs.nixlore.dev>
References: <208189@nixpkgs.nixlore.dev> <208189.patch.9d649fd78c30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208189#discussion_r1059005694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nebula/default.nix b/pkgs/tools/networking/nebula/default.nix
> @@ -17,6 +17,8 @@ buildGoModule rec {
>  
>    ldflags = [ "-X main.Build=${version}" ];
>  
> +  passthru.tests.nebula = nixosTests.nebula;

```suggestion
  passthru.tests = {
    inherit (nixosTests) nebula;
  };
```
