From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkplaces: init at unstable-2022-05-10
Date: Tue, 16 Aug 2022 14:04:53 +0000
Message-ID: <176955.rc946822183@nixpkgs.nixlore.dev>
In-Reply-To: <176955.rc945660361@nixpkgs.nixlore.dev>
References: <176955@nixpkgs.nixlore.dev> <176955.rc945660361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176955#discussion_r946822183
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/darkplaces/default.nix b/pkgs/games/darkplaces/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    patchelf \
> +      --add-needed ${libvorbis}/lib/libvorbisfile.so \
> +      --add-needed ${libvorbis}/lib/libvorbis.so \
> +      $out/bin/darkplaces

I'm not disagreeing with you on that.

```
  postFixup = ''
    patchelf \
      --add-needed libvorbisfile.so \
      $out/bin/darkplaces
  '';
```

Doing the above, results in the following error:

```
/nix/store/nx41mlpg71lfpznjf495fxk3amghsxp2-darkplaces/bin/darkplaces: error while loading shared libraries: libvorbisfile.so: cannot open shared object file: No such file or directory
```

when trying to execute the application. that's why I set it to the full path.
