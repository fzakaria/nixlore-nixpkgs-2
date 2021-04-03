From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.5.0
Date: Sat, 03 Apr 2021 19:30:57 +0000
Message-ID: <97365.rc606701783@nixpkgs.nixlore.dev>
In-Reply-To: <97365.patch.ffcea2fdfbd6@nixpkgs.nixlore.dev>
References: <97365@nixpkgs.nixlore.dev> <97365.patch.ffcea2fdfbd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97365#discussion_r606701783
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/protege/default.nix b/pkgs/applications/science/logic/protege/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  # makeWrapper flags adapted from protege's run.sh script (see extracted sources)
> +  installPhase = ''
> +    mkdir -p $out/src
> +    mv * $out/src
> +
> +    mkdir -p $out/bin
> +    makeWrapper ${jre}/bin/java $out/bin/${pname} \

This wrapper is a bit problematic as it reproduces the included `run.sh` file which then needs to be kept in sync. I patched the included script instead in my derivation
```
substituteInPlace $out/run.sh --replace 'java ' '${jre8}/bin/java ' --replace 'bundles' "$out/bundles" --replace ':bin' ":$out/bin"
chmod +x $out/run.sh
ln -s $out/run.sh $out/bin/protege
```
