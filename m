From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] soundux: init at 0.2.7
Date: Thu, 08 Jul 2021 09:33:58 +0000
Message-ID: <129571.rc666031403@nixpkgs.nixlore.dev>
In-Reply-To: <129571.rc665719909@nixpkgs.nixlore.dev>
References: <129571@nixpkgs.nixlore.dev> <129571.rc665719909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129571#discussion_r666031403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundux/default.nix b/pkgs/applications/audio/soundux/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    cp -r dist soundux-${version} $out/opt
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper $out/opt/soundux-${version} $out/bin/soundux \
> +      --prefix LD_LIBRARY_PATH ":" ${dynamicLibraries} \
> +      "''${gappsWrapperArgs[@]}" \
> +      ${lib.optionalString downloaderSupport "--prefix PATH \":\" " + downloaderPath}

The variable is not reused anywhere so we don't actually need to declare it in the first place.
