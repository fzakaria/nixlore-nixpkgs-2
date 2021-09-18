From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Sat, 18 Sep 2021 07:56:36 +0000
Message-ID: <136777.rc711538213@nixpkgs.nixlore.dev>
In-Reply-To: <136777.patch.91e495708137@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev> <136777.patch.91e495708137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#discussion_r711538213
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
> @@ -31,93 +22,160 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [ buildcatrust ];
> 
>    configurePhase = ''
>      ln -s nss/lib/ckfw/builtins/certdata.txt
> 
> -    cat << EOF > blacklist.txt
> -    ${lib.concatStringsSep "\n" (map (c: ''"${c}"'') blacklist)}
> +    cat << EOF > blocklist.txt

```suggestion
    cat << 'EOF' > blocklist.txt
```
Otherwise variables are expanded, which could mangle some text if it contains a `$`. It could also break if the text contains an `EOF`, so I'd suggest `pkgs.writeText` to put the text into a file and copying it here.
