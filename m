From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: change fallback dns servers
Date: Sat, 04 Jul 2020 08:39:59 +0000
Message-ID: <92061.rc449753388@nixpkgs.nixlore.dev>
In-Reply-To: <92061.rc449190656@nixpkgs.nixlore.dev>
References: <92061@nixpkgs.nixlore.dev> <92061.rc449190656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92061#discussion_r449753388
X-GitHub-Login: Mic92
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

Well, given that their is no preference I don't know how to proceed. Some may want to remove the google one?
