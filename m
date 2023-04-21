From: "Rampoina" <Rampoina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kobodeluxe: fix game being stuck in the pause state
Date: Fri, 21 Apr 2023 17:37:36 +0000
Message-ID: <226299.rc1174021573@nixpkgs.nixlore.dev>
In-Reply-To: <226299.rc1168424636@nixpkgs.nixlore.dev>
References: <226299@nixpkgs.nixlore.dev> <226299.rc1168424636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226299#discussion_r1174021573
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/kobodeluxe/default.nix b/pkgs/games/kobodeluxe/default.nix
> @@ -9,11 +9,22 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace ./configure --replace "CONFIGDIR='HOME>>'" "CONFIGDIR='HOME>>/.config/${pname}/'";
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/${meta.mainProgram} \
> +      --run "mkdir -p ~/.config/${pname}" \
> +      --add-flags "-scores ~/.config/${pname}"
> +  '';

Do you mean adding a comment in the source? Sure.
Do you think saving the scores in ~/.config/kobodeluxe is still ok?
