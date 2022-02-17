From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediaelch: fix loading of libmediainfo
Date: Thu, 17 Feb 2022 12:39:29 +0000
Message-ID: <160200.rc809005005@nixpkgs.nixlore.dev>
In-Reply-To: <160200.rc807315678@nixpkgs.nixlore.dev>
References: <160200@nixpkgs.nixlore.dev> <160200.rc807315678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160200#discussion_r809005005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mediaelch/default.nix b/pkgs/applications/misc/mediaelch/default.nix
> @@ -38,6 +40,10 @@ mkDerivation rec {
>      substituteInPlace MediaElch.pro --replace "/usr" "$out"
>    '';
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/MediaElch --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libmediainfo ]}"

The file is loaded here https://github.com/Komet/MediaElch/blob/v2.8.14/src/data/MediaInfoFile.cpp#L23 somehow. Could we patch that instead?
