From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 17:26:20 +0000
Message-ID: <173937.rc888207035@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888164316@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888164316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888207035
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9018,6 +9018,10 @@ with pkgs;
>      openvpn_24
>      openvpn;
>  
> +  openvpn3 = callPackage ../tools/networking/openvpn3 {
> +    inherit (python3Packages) docutils jinja2 dbus-python wrapPython pygobject3;

`openvpn3-linux` seems to be a complex derivation that mixes C code and Python code. I don't think we can use generic Python builders for that. Or I don't know how.
