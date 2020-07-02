From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: change fallback dns servers
Date: Thu, 02 Jul 2020 18:13:24 +0000
Message-ID: <92061.rc449190656@nixpkgs.nixlore.dev>
In-Reply-To: <92061.patch.ab2d27e92a4e@nixpkgs.nixlore.dev>
References: <92061@nixpkgs.nixlore.dev> <92061.patch.ab2d27e92a4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92061#discussion_r449190656
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -170,8 +170,22 @@ in stdenv.mkDerivation {
>      "-Dman=true"
>    ];
>  
> -  preConfigure = ''
> +  preConfigure = let
> +    defaultDnsServers = [
> +      # We use these public name services, ordered by their privacy policy (hopefully):

I'm not sure if the ordering here actually means anything - it seems resolved picks one (or multiple) arbitrary server from the list:

https://systemd.network/resolved.conf.html#DNS=
