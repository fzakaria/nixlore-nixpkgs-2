From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Wed, 02 Jun 2021 09:35:51 +0000
Message-ID: <123287.rc643789739@nixpkgs.nixlore.dev>
In-Reply-To: <123287.rc643102642@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.rc643102642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r643789739
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/pipeworld/default.nix b/pkgs/applications/window-managers/pipeworld/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    # Copy appl's source
> +    cp -r ./pipeworld/* $out/share/${pname}/
> +
> +    # Add command
> +    echo "#!${runtimeShell}
> +
> +    exec arcan $out/share/${pname}" > $out/bin/${pname}
> +    chmod +x $out/bin/${pname}

I had never seen `$@` before you mentioned it. I looked it up, and I can't see where a `$@` would fit? But I have little knowledge of Bash scripting, so I don't know.
