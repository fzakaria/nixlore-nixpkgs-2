From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ticktick: init at 1.0.80
Date: Mon, 04 Sep 2023 09:29:07 +0000
Message-ID: <253113.rc1314683009@nixpkgs.nixlore.dev>
In-Reply-To: <253113.patch.ee6a7153f8e5@nixpkgs.nixlore.dev>
References: <253113@nixpkgs.nixlore.dev> <253113.patch.ee6a7153f8e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253113#discussion_r1314683009
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ticktick/default.nix b/pkgs/applications/office/ticktick/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    cp -av $out/opt/TickTick/* $out/opt/${final.pname}
> +    cp -av $out/usr/share/* $out/share
> +    rm -rf $out/usr $out/opt/TickTick
> +    ln -sf "$out/opt/${final.pname}/${final.pname}" "$out/bin/${final.pname}"
> +    sed -i \

I've just realised you could use `substituteInPlace` instead of `sed` here.
https://nixos.org/manual/nixpkgs/stable/#fun-substitute
```
substituteInPlace "$out/share/applications/${final.pname}.desktop" \
  --replace "Exec=/opt/TickTick/ticktick" "Exec=$out/bin/${final.pname}"
```
(didn't test this code)
