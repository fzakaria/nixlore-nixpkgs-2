From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Wed, 23 Feb 2022 00:04:57 +0000
Message-ID: <161221.rc812462590@nixpkgs.nixlore.dev>
In-Reply-To: <161221.r890493938@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev> <161221.r890493938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#discussion_r812462590
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine_heaven/default.nix b/pkgs/applications/graphics/unigine_heaven/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  opl = openal; #need for wrapProgram
> +  lgl = libGL;
> +
> +  installPhase = ''
> +    cp $src extract.run
> +    chmod +x ./extract.run
> +    ./extract.run --target $out

No need to make an extra copy of the sources just to add the executable flag. The .run file is actually a shell script (with an embedded tar archive) so you can simply do this instead:
```
sh $src --target $out
```

This way you don't have to set +x on the file, since the sh interpreter just reads it normally instead of asking the system to execute it. (the system would look at the file and see that it is a script for sh and just ask sh to read and interpret it anyway)
