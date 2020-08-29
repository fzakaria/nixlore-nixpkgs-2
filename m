From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustscan: init at 1.8.0
Date: Sat, 29 Aug 2020 14:52:15 +0000
Message-ID: <96576.rc479657017@nixpkgs.nixlore.dev>
In-Reply-To: <96576.rc479614215@nixpkgs.nixlore.dev>
References: <96576@nixpkgs.nixlore.dev> <96576.rc479614215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96576#discussion_r479657017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rustscan/default.nix b/pkgs/tools/security/rustscan/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  cargoSha256 = "0mj214f2md7kjknmcayc5dcfmlk2b8mqkn7kxzdis8qv9a5xcbk8";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  fixupPhase = ''
> +    wrapProgram $out/bin/rustscan --prefix PATH ":" ${nmap}/bin ;
> +  '';

Took me a few tries but I got it working. Thanks!
