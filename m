From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/sudo: Add support for sudo-rs
Date: Thu, 07 Sep 2023 19:56:49 +0000
Message-ID: <253876.rc1319058083@nixpkgs.nixlore.dev>
In-Reply-To: <253876.rc1318855148@nixpkgs.nixlore.dev>
References: <253876@nixpkgs.nixlore.dev> <253876.rc1318855148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253876#discussion_r1319058083
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -740,6 +740,7 @@ in {
>    strongswan-swanctl = handleTest ./strongswan-swanctl.nix {};
>    stunnel = handleTest ./stunnel.nix {};
>    sudo = handleTest ./sudo.nix {};
> +  sudo-rs = handleTest ./sudo.nix { sudo = pkgs.sudo-rs; };

In the test you would also need to do

````
{ pkgs, sudo ? pkgs.sudo, ... }: {
  ...
   nodes = {
     ...
       security.sudo.package = sudo;
   ...
   

```
