From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Wed, 16 Sep 2020 11:39:39 +0000
Message-ID: <98030.rc489369921@nixpkgs.nixlore.dev>
In-Reply-To: <98030.patch.ce3b4a623f11@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev> <98030.patch.ce3b4a623f11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#discussion_r489369921
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "-DUSE_EXTERNAL_GLFW=ON"
> +    "-DSHARED=ON"
> +  ] ++ lib.optional includeEverything "-DINCLUDE_EVERYTHING=ON";
> +
> +  # disable -Werror=format-security until new version (>3.0.0) is released with this fix
> +  # https://github.com/raysan5/raylib/pull/1305
> +  hardeningDisable = [ "format" ];
> +

Should fix the audio problem:
```suggestion
  postFixup = ''
    wrapProgram $out/lib/*.so --prefix LD_LIBRARY_PATH : {alsaLib}/lib
  '';
```
