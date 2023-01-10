From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lens: 5.5.3 -> 6.3.0
Date: Tue, 10 Jan 2023 20:38:22 +0000
Message-ID: <209958.rc1066304890@nixpkgs.nixlore.dev>
In-Reply-To: <209958.patch.1142fe9af613@nixpkgs.nixlore.dev>
References: <209958@nixpkgs.nixlore.dev> <209958.patch.1142fe9af613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209958#discussion_r1066304890
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/lens/default.nix b/pkgs/applications/networking/cluster/lens/default.nix
> @@ -24,6 +24,9 @@ appimageTools.wrapType2 {
>      ''
>        mv $out/bin/${name} $out/bin/${pname}
>  
> +      wrapProgram $out/bin/${pname} \

So this is an interesting problem. You don't have `wrapProgram` because you don't have `makeWrapper` in your `nativeBuildInputs`. But it's an appimage builder so you don't control the inputs

It looks like losslesscut-bin does a `source "${makeWrapper}/nix-support/setup-hook"` right before their `wrapProgram` call and makes that an argument to the package file to get around that. That seems quite ugly, but I don't have a better suggestion really so I guess do that if you are interested in wayland support
