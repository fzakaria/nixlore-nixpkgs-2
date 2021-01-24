From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getmail6: init at 6.9
Date: Sun, 24 Jan 2021 07:35:18 +0000
Message-ID: <104054.rc563251540@nixpkgs.nixlore.dev>
In-Reply-To: <104054.rc563206665@nixpkgs.nixlore.dev>
References: <104054@nixpkgs.nixlore.dev> <104054.rc563206665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104054#discussion_r563251540
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/getmail6/default.nix b/pkgs/tools/networking/getmail6/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  postPatch = ''
> +    # getmail spends a lot of effort to build an absolute path for
> +    # documentation installation; too bad it is counterproductive now
> +    sed -e '/datadir or prefix,/d' -i setup.py
> +  '';
> +
> +  meta = with stdenv.lib; {

Thanks, and updated the diff.
