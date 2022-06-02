From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 17:38:14 +0000
Message-ID: <173937.rc888216665@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888164316@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888164316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888216665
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

Actually, `openvpn3` CLI tool is a C++ program, and `openvpn2` CLI tool is a Python script: https://github.com/NixOS/nixpkgs/pull/120352#issuecomment-862504213
I think that means that the resulting `openvpn3-linux` derivation would still have to be built with a generic builder. What I think we could do is to split up `openvpn2` CLI tool and `openvpn3` CLI tool into different derivations, and have `openvpn3-linux` derivation compose the two. I'll look into it, but I'm not very knowledgeable on how to do that, and I don't know how good of an idea that would be anyway.
