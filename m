From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logseq: init at 0.0.13
Date: Sun, 09 Jan 2022 04:23:47 +0000
Message-ID: <116745.rc780733264@nixpkgs.nixlore.dev>
In-Reply-To: <116745.patch.1c126c119e64@nixpkgs.nixlore.dev>
References: <116745@nixpkgs.nixlore.dev> <116745.patch.1c126c119e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116745#discussion_r780733264
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      --replace Exec=Logseq Exec=${pname} \
> +      --replace Icon=Logseq Icon=$out/share/${pname}/resources/app/icons/logseq.png
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper ${electron}/bin/electron $out/bin/${pname} \

Hey @weihua-lu, I'm investigating a nixos-specific issue with logseq (https://github.com/logseq/logseq/issues/3132) and I was wondering: why are we providing our own version of electron here? The appimage runs fine on its own, does that not mean it could run without this wrapping?
I'm asking because the appimage on its own doesn't have the issue.
