From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libprom: init at 0.1.1
Date: Thu, 18 Jun 2020 05:24:30 +0000
Message-ID: <90706.rc441975107@nixpkgs.nixlore.dev>
In-Reply-To: <90706.patch.ca4ca3c2f2f7@nixpkgs.nixlore.dev>
References: <90706@nixpkgs.nixlore.dev> <90706.patch.ca4ca3c2f2f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90706#discussion_r441975107
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libprom/default.nix b/pkgs/development/libraries/libprom/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/digitalocean/prometheus-client-c/";
> +    description = "A Prometheus Client in C";
> +    platforms = stdenv.lib.platforms.unix;
> +    license = stdenv.lib.licenses.asl20;
> +    maintainers = [ maintainers.cfsmp3 ];

You already use `stdenv.lib.*` almost everywhere in here, so might as well drop it from up top and use it actually-everywhere:

```suggestion
  meta = {
    homepage = "https://github.com/digitalocean/prometheus-client-c/";
    description = "A Prometheus Client in C";
    platforms = stdenv.lib.platforms.unix;
    license = stdenv.lib.licenses.asl20;
    maintainers = [ stdenv.lib.maintainers.cfsmp3 ];
```
