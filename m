From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanovna-saver: init at 0.3.7
Date: Wed, 21 Oct 2020 11:59:11 +0000
Message-ID: <101244.rc509218020@nixpkgs.nixlore.dev>
In-Reply-To: <101244.rc509194276@nixpkgs.nixlore.dev>
References: <101244@nixpkgs.nixlore.dev> <101244.rc509194276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101244#discussion_r509218020
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nanovna-saver/default.nix b/pkgs/applications/science/electronics/nanovna-saver/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  dontWrapGApps = true;
> +  dontWrapQtApps = true;
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/NanoVNASaver \
> +      "''${gappsWrapperArgs[@]}" \
> +      "''${qtWrapperArgs[@]}"

I actually thought the same. But without it, the executable doesn't start and fails with the dreaded `qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""`. I'm not sure how else this can be solved.
