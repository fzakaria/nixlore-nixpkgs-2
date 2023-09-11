From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencomposite: init at unstable-2023-07-02
Date: Mon, 11 Sep 2023 08:34:45 +0000
Message-ID: <245858.rc1321187365@nixpkgs.nixlore.dev>
In-Reply-To: <245858.rc1321168493@nixpkgs.nixlore.dev>
References: <245858@nixpkgs.nixlore.dev> <245858.rc1321168493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245858#discussion_r1321187365
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/opencomposite/default.nix b/pkgs/applications/graphics/opencomposite/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/lib/opencomposite
> +    cp -r bin/ $out/lib/opencomposite
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

I just realized, that the path didn't quite make sense. I have moved this to `pkgs/development/libraries` instead, as it's really just an alternative implementation of `openvr`
