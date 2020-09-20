From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] truvari: 1.3.4 -> 2.0.2, add new dependencies & fix build
Date: Sun, 20 Sep 2020 03:37:00 +0000
Message-ID: <98283.rc491647468@nixpkgs.nixlore.dev>
In-Reply-To: <98283.patch.ccf46455001d@nixpkgs.nixlore.dev>
References: <98283@nixpkgs.nixlore.dev> <98283.patch.ccf46455001d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98283#discussion_r491647468
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bwapy/default.nix b/pkgs/development/python-modules/bwapy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +  postPatch = ''
> +    # replace bundled bwa
> +    rm -r bwa/*
> +    cp ${bwa}/lib/*.a ${bwa}/include/*.h bwa/
> +
> +    substituteInPlace setup.py \
> +      --replace 'setuptools>=49.2.0' 'setuptools'

I think this was meant to circumvent some regression from 49.0.... kind of sad that python packaging is always in a state a semi-brokeness
