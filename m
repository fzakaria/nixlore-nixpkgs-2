From: "elizagamedev" <elizagamedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki-bin: fix SSL errors in certain addons
Date: Thu, 06 Oct 2022 03:21:57 +0000
Message-ID: <194335.rc988515970@nixpkgs.nixlore.dev>
In-Reply-To: <194335.rc986495147@nixpkgs.nixlore.dev>
References: <194335@nixpkgs.nixlore.dev> <194335.rc986495147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194335#discussion_r988515970
X-GitHub-Login: elizagamedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
> @@ -58,6 +58,7 @@ if stdenv.isLinux then buildFHSUserEnv (appimageTools.defaultFhsEnvArgs // {
>    targetPkgs = pkgs: (with pkgs; [ xorg.libxkbfile krb5 ]);
>  
>    runScript = writeShellScript "anki-wrapper.sh" ''
> +    export SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt

Hmm, it looks like if I use the path in cacert, it would ignore any configuration done in [ca.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/ca.nix). Then again, I guess it's not guaranteed that this path will exist on every Linux distro, so there will be issues regardless...

To respect NixOS/other distro configuration, perhaps we should set `SSL_CERT_FILE` conditionally if certain well-known file paths exist? For example, something like...

```sh
for i in /etc/ssl/certs/ca-bundle.crt \
           /etc/ssl/certs/ca-certificates.crt \
           /etc/pki/tls/certs/ca-bundle.crt \
           ${cacert}/etc/ssl/certs/ca-bundle.crt
do
  if test -f "$i"; then
    export SSL_CERT_FILE="$i"
    break
  fi
done

exec ${unpacked}/bin/anki
```
