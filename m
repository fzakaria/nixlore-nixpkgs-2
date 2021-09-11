From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdns: 2020-11-22 -> 2021-07-18
Date: Sat, 11 Sep 2021 21:18:49 +0000
Message-ID: <137137.rc706673411@nixpkgs.nixlore.dev>
In-Reply-To: <137137.rc706660210@nixpkgs.nixlore.dev>
References: <137137@nixpkgs.nixlore.dev> <137137.rc706660210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137137#discussion_r706673411
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/ncdns/default.nix b/pkgs/servers/dns/ncdns/default.nix
> @@ -1,27 +1,104 @@
> [...]
> +  preBuild = ''
> +    chmod -R u+w vendor
> +    mv -t . vendor/go.{mod,sum}
> +  '';
> +
> +  preCheck = ''
> +    # needed to run the ncdns test suite
> +    ln -s $PWD/vendor ../../go/src

Nope, this doesn't work.
