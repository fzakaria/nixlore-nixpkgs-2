From: "axelf4" <axelf4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add a package for ble.sh
Date: Sun, 03 Apr 2022 09:37:33 +0000
Message-ID: <160857.rc841194473@nixpkgs.nixlore.dev>
In-Reply-To: <160857.patch.db2393e482de@nixpkgs.nixlore.dev>
References: <160857@nixpkgs.nixlore.dev> <160857.patch.db2393e482de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160857#discussion_r841194473
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/blesh/default.nix b/pkgs/misc/blesh/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    mkdir contrib/.git 
> +  '';
> +  installPhase = ''
> +    mkdir -p $out/share/doc
> +    mv out/doc $out/share/doc/blesh
> +    mv out $out/share/blesh
> +  '';
> +

I would find it useful to add the `ble.sh` shell script to PATH, if that is still acceptable even though it is not an executable. This would do it:
```
preFixup = ''
  mkdir $out/bin
  cat >$out/bin/ble.sh <<EOF
  source $out/ble.sh
  EOF
'';
```
