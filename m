From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_6: init at 6.0
Date: Thu, 23 Mar 2023 23:15:02 +0000
Message-ID: <222549.rc1146967194@nixpkgs.nixlore.dev>
In-Reply-To: <222549.rc1145245239@nixpkgs.nixlore.dev>
References: <222549@nixpkgs.nixlore.dev> <222549.rc1145245239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222549#discussion_r1146967194
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/6.nix b/pkgs/development/libraries/ffmpeg/6.nix
> @@ -0,0 +1,13 @@
> [...]
> +  extraPatches = [
> +    # this can be removed post 6.1
> +    {
> +      name = "fix_aacps_tablegen";
> +      url = "https://git.ffmpeg.org/gitweb/ffmpeg.git/patch/814178f92647be2411516bbb82f48532373d2554";
> +      hash = "sha256-FQV9/PiarPXCm45ldtCsxGHjlrriL8DKpn1LaKJ8owI=";
> +    }
> +  ];

> What I don't particularly like about this, is that if you now do `ffmpeg_6.override { nv-codec-headers = nv-codec-headers-12; }`, it looks like it should do something, but since that argument is ignored in favor of nv-codec-headers-11... it won't do anything. :/

I don't think it's that bad. Users that do such overrides should be capable of reading nix expressions and understand that this is what happening. However, perhaps putting a comment at the top of the file, where the `nv-codec-headers*` function arguments are defined, would be helpful for those users overriding this dependency.
