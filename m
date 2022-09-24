From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fire: init at 1.0.0.3
Date: Sat, 24 Sep 2022 15:46:16 +0000
Message-ID: <188515.rc979265088@nixpkgs.nixlore.dev>
In-Reply-To: <188515.rc978878083@nixpkgs.nixlore.dev>
References: <188515@nixpkgs.nixlore.dev> <188515.rc978878083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188515#discussion_r979265088
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fire/default.nix b/pkgs/applications/audio/fire/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  # JUCE handles installation during buildPhase
> +  dontInstall = true;
> +
> +  meta = with lib; {
> +    description = "Multi-band distortion plugin by Wings";
> +    homepage = "https://github.com/jerryuhoo/Fire";
> +    license = licenses.agpl3Only; # Not clarified if Only or Plus
> +    platforms = platforms.all;

`all` isn't accurate cuz of all the embedded targets in there which have no use for VST3s, but neither is just `unix` if we're honest… meh.
