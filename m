From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediaelch: fix loading of libmediainfo
Date: Wed, 16 Feb 2022 22:59:39 +0000
Message-ID: <160200.rc808525429@nixpkgs.nixlore.dev>
In-Reply-To: <160200.rc807315678@nixpkgs.nixlore.dev>
References: <160200@nixpkgs.nixlore.dev> <160200.rc807315678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160200#discussion_r808525429
X-GitHub-Login: Stunkymonkey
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

ok thanks for the suggestions. works now. better this way?
