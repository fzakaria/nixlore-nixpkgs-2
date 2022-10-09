From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypolicyd-spf 2.0.2 -> spf-engine 2.9.3
Date: Sun, 09 Oct 2022 14:45:18 +0000
Message-ID: <195197.rc990797909@nixpkgs.nixlore.dev>
In-Reply-To: <195197.patch.3d8ffea12c29@nixpkgs.nixlore.dev>
References: <195197@nixpkgs.nixlore.dev> <195197.patch.3d8ffea12c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195197#discussion_r990797909
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/spf-engine/default.nix b/pkgs/servers/mail/spf-engine/default.nix
> @@ -1,12 +1,12 @@
>  { lib, buildPythonApplication, fetchurl, pyspf }:
>  
>  buildPythonApplication rec {
> -  pname = "pypolicyd-spf";
> -  majorVersion = "2.0";
> -  version = "${majorVersion}.2";
> +  pname = "spf-engine";
> +  majorVersion = builtins.head (builtins.match "([0-9]+\.[0-9]+)\..*" version);

We have version handling functions in `lib/versions.nix`
