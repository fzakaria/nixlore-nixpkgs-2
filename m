From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-workspaces: fix patchelf for liblttng-ust
Date: Tue, 21 Sep 2021 21:53:04 +0000
Message-ID: <138734.rc713446053@nixpkgs.nixlore.dev>
In-Reply-To: <138734.rc712573476@nixpkgs.nixlore.dev>
References: <138734@nixpkgs.nixlore.dev> <138734.rc712573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138734#discussion_r713446053
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/aws-workspaces/default.nix b/pkgs/applications/networking/remote/aws-workspaces/default.nix
> @@ -45,6 +45,10 @@ stdenv.mkDerivation rec {
>      ${dpkg}/bin/dpkg -x $src $out
>    '';
>  
> +  preFixup = ''
> +    patchelf --replace-needed liblttng-ust.so.0 liblttng-ust.so $out/bin/libcoreclrtraceptprovider.so

> Why is the shared object under bin/ ?

libcoreclrtraceptprovider is part of the .NET runtime. The runtime is usually packaged with each application. If you open the source deb you'll see that the binary and dlls and the runtime are all in /opt/workspacesclient .

Having said that I moved all that stuff to /lib in f18dd09fc2e0dfac0418f40f4c56fbb97d0ef5c4 if you think that's better?
