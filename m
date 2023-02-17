From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/imaginary: init
Date: Fri, 17 Feb 2023 22:03:51 +0000
Message-ID: <215222.rc1110407147@nixpkgs.nixlore.dev>
In-Reply-To: <215222.rc1103909178@nixpkgs.nixlore.dev>
References: <215222@nixpkgs.nixlore.dev> <215222.rc1103909178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215222#discussion_r1110407147
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/imaginary.nix b/nixos/modules/services/networking/imaginary.nix
> @@ -0,0 +1,110 @@
> [...]
> +  cfg = config.services.imaginary;
> +in {
> +  options.services.imaginary = {
> +    enable = mkEnableOption (mdDoc "imaginary image processing microservice");
> +
> +    address = mkOption {
> +      type = types.str;
> +      default = "";

> `localhost` usually includes `::1` as well, at least if the application doesn't toss all but the first result of `getaddrinfo`

Doesn't work in this case:
```
$ curl 127.0.0.1:8088
{"imaginary":"1.2.4","bimg":"1.1.4","libvips":"8.14.1"}
$ curl [::1]:8088
curl: (7) Failed to connect to ::1 port 8088 after 0 ms: Couldn't connect to server
```
