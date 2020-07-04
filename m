From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper: init at 2.0.1
Date: Sat, 04 Jul 2020 22:00:39 +0000
Message-ID: <91647.rc449808715@nixpkgs.nixlore.dev>
In-Reply-To: <91647.rc449465666@nixpkgs.nixlore.dev>
References: <91647@nixpkgs.nixlore.dev> <91647.rc449465666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91647#discussion_r449808715
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/whisper/default.nix b/pkgs/applications/science/biology/whisper/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildPhase = "make -j $NIX_BUILD_CORES";
> +
> +  meta = with stdenv.lib; {
> +    description = "Short read sequence mapper";
> +    license = licenses.gpl3;
> +    homepage = "https://github.com/refresh-bio/whisper";
> +    maintainers = with maintainers; [ jbedo ];
> +    platforms = platforms.linux;

The documentation only mentioned windows and linux, but I think it should work on macos. I don't have macos to try, so I've updated platforms to all and we'll see if CI builds.
