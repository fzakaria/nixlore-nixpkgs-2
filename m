From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Tue, 14 Jul 2020 08:12:37 +0000
Message-ID: <92621.rc454182114@nixpkgs.nixlore.dev>
In-Reply-To: <92621.patch.fa452a0e58ac@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.patch.fa452a0e58ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r454182114
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/navidrome.nix b/nixos/modules/services/misc/navidrome.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +    services.navidrome = {
> +      enable = mkEnableOption "Enable Navidrome music server and streamer";
> +
> +      settings = lib.mkOption {
> +        type = types.attrs;
> +        default = {};
> +        example = {

You should use `literalExample` to render this correctly in the manual, otherwise al the formatting will go away.
Use it like this:
```
literalExample ''
  Nix code here
'';
```

In general, you should build the manual and open it to check the result. 
You can build it with 
```
$ nix build -f nixos/release.nix manual.x86_64-linux
```
then open `result/share/doc/nixos/index.html` with a browser.
To check the description of your new NixOS options click "next" at the top of the page and use the find-in-page feature of the browser.
