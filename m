From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: wrap sonic-pi-server.rb as standalone executable
Date: Wed, 25 Aug 2021 22:25:10 +0000
Message-ID: <135685.rc696154788@nixpkgs.nixlore.dev>
In-Reply-To: <135685.patch.4f7012bef7c7@nixpkgs.nixlore.dev>
References: <135685@nixpkgs.nixlore.dev> <135685.patch.4f7012bef7c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135685#discussion_r696154788
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
> @@ -104,6 +104,11 @@ mkDerivation rec {
>      wrapQtApp "$out/bin/sonic-pi" \
>        --prefix PATH : ${ruby}/bin:${bash}/bin:${supercollider}/bin:${jack2}/bin \
>        --set AUBIO_LIB "${aubio}/lib/libaubio.so"
> +    makeWrapper \
> +      $out/app/server/ruby/bin/sonic-pi-server.rb \
> +      $out/bin/sonic-pi-server \
> +      --prefix PATH : ${ruby}/bin:${bash}/bin:${supercollider}/bin:${jack2}/bin \

```suggestion
      --prefix PATH : ${lib.makeBinPath [ bash jack2 ruby supercollider ] \
```
