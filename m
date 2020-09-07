From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/caddy: add support for caddy v2 (take 2)
Date: Mon, 07 Sep 2020 06:08:48 +0000
Message-ID: <97217.rc484200829@nixpkgs.nixlore.dev>
In-Reply-To: <97217.patch.94ed8606c685@nixpkgs.nixlore.dev>
References: <97217@nixpkgs.nixlore.dev> <97217.patch.94ed8606c685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97217#discussion_r484200829
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
> @@ -2,35 +2,23 @@
> [...]
> -    import "github.com/caddyserver/caddy/caddy/caddymain"
> -    func main() {
> -      caddymain.EnableTelemetry = false
> -      caddymain.Run()
> -    }
> -    EOF
> -  '';
> +  vendorSha256 = "09vnci9pp8zp7bvn8zj68wslz2nc54nhcd0ll31sqfjbp00215mj";

This checksum is incorrect. This is an output derivation, so if you already had Caddy built with `09vnci9pp8zp7bvn8zj68wslz2nc54nhcd0ll31sqfjbp00215mj` vendor it would still continue to work on your computer despite incorrect checksum.

This is also likely why update to 2.1.1 doesn't work, as when updating you should first insert incorrect checksum in this field.

```suggestion
  vendorSha256 = "004hpjxpp18f71vy5v5ky0g07a8d5xh5qwl5b4bbx34hpf8yxs81";
```
