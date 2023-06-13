From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upscayl: init at 2.5.5
Date: Tue, 13 Jun 2023 06:56:23 +0000
Message-ID: <237494.rc1227618924@nixpkgs.nixlore.dev>
In-Reply-To: <237494.rc1227609155@nixpkgs.nixlore.dev>
References: <237494@nixpkgs.nixlore.dev> <237494.rc1227609155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237494#discussion_r1227618924
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/upscayl/default.nix b/pkgs/applications/graphics/upscayl/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +      cp ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
> +      cp ${appimageContents}/${pname}.png $out/share/pixmaps/${pname}.png
> +
> +      substituteInPlace $out/share/applications/${pname}.desktop \
> +        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
> +    '';
> +
> +    meta = with lib; {

Set the license to `licenses.agpl3Only;` for now and will create an issue to confirm if the author wants to support only that version or future versions of the AGPL license.
