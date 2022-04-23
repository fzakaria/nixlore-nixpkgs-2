From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wp4nix: init at 1.0.0
Date: Sat, 23 Apr 2022 21:07:45 +0000
Message-ID: <169183.rc857035655@nixpkgs.nixlore.dev>
In-Reply-To: <169183.rc856897554@nixpkgs.nixlore.dev>
References: <169183@nixpkgs.nixlore.dev> <169183.rc856897554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169183#discussion_r857035655
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wp4nix/default.nix b/pkgs/development/tools/wp4nix/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace main.go --replace nix-hash ${nix}/bin/nix-hash
> +    substituteInPlace svn.go --replace '"svn"' '"${subversion}/bin/svn"'
> +  '';
> +
> +  meta = with lib; {
> +    description = "like wp2nix, but in go and using svn";

This description is generally kind of useless. It does not tell you what this software does. I know it's my description, but that wasn't really intended to be read by anyone.
