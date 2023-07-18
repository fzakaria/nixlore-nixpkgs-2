From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.magick: init at 1.6.0
Date: Tue, 18 Jul 2023 19:46:42 +0000
Message-ID: <243687.c1640902922@nixpkgs.nixlore.dev>
In-Reply-To: <243687@nixpkgs.nixlore.dev>
References: <243687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243687#issuecomment-1640902922
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> +  magick =
> +    (prev.luaLib.overrideLuarocks prev.magick
> +    { disabled = !isLuaJIT; }
> +    ).overrideAttrs (oa: {
> ```

Pretty cool that this works

> or simpler: `meta.broken = !isLuaJIT; `:D

True! I tried this earlier but didn't realize that the error message I was getting was related to image.nvim using the 5.1 version instead of the JIT version. Everything should be fixed now.
