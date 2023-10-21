From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Sat, 21 Oct 2023 15:34:26 +0000
Message-ID: <259855.rc1367747960@nixpkgs.nixlore.dev>
In-Reply-To: <259855.patch.5b38e9fe1310@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev> <259855.patch.5b38e9fe1310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#discussion_r1367747960
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xpipe/default.nix b/pkgs/applications/networking/xpipe/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    substituteInPlace $out/share/applications/${displayname}.desktop --replace "Icon=" "Icon=$out"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Your entire server infrastructure at your fingertips";
> +    homepage = "https://github.com/xpipe-io/${pname}";

Do not parameterize `pname`. Write it directly.
