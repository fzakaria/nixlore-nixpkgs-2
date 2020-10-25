From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxdomain: init at 1.0.1
Date: Sun, 25 Oct 2020 18:31:25 +0000
Message-ID: <101669.rc511632104@nixpkgs.nixlore.dev>
In-Reply-To: <101669.rc511630835@nixpkgs.nixlore.dev>
References: <101669@nixpkgs.nixlore.dev> <101669.rc511630835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101669#discussion_r511632104
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nxdomain/default.nix b/pkgs/tools/networking/nxdomain/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  postCheck = ''
> +    echo example.org > simple.list
> +    python -m nxdomain --format dnsmasq --out dnsmasq.conf --simple ./simple.list
> +    grep -q 'address=/example.org/' dnsmasq.conf
> +  '';
> +
> +  meta = with lib; {

Done, thanks.
