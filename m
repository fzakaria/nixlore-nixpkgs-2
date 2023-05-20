From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add Gaupol application
Date: Sat, 20 May 2023 13:29:58 +0000
Message-ID: <229802.rc1199612752@nixpkgs.nixlore.dev>
In-Reply-To: <229802.patch.ffb6b6078e80@nixpkgs.nixlore.dev>
References: <229802@nixpkgs.nixlore.dev> <229802.patch.ffb6b6078e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229802#discussion_r1199612752
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gaupol/default.nix b/pkgs/applications/video/gaupol/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  postInstall = ''
> +    # Causes fatal ldconfig cache generation attempt on non-NixOS Linux
> +    for mkfile in $out/lib/python3.9/site-packages/aeidon/paths.py ; do
> +      substituteInPlace $mkfile \
> +        --replace '/gaupol-1.11.data/data/share' $out/share
> +    done
> +  '';
> +

```suggestion
```
