From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/packetbeat: Add packetbeat module
Date: Wed, 16 Sep 2020 16:51:52 +0000
Message-ID: <97152.rc489582757@nixpkgs.nixlore.dev>
In-Reply-To: <97152.rc483945299@nixpkgs.nixlore.dev>
References: <97152@nixpkgs.nixlore.dev> <97152.rc483945299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97152#discussion_r489582757
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/packetbeat.nix b/nixos/modules/services/logging/packetbeat.nix
> @@ -0,0 +1,256 @@
> [...]
> +          };
> +          nfs = {
> +            ports = [ 2049 ];
> +          };
> +          tls = {
> +            ports = [ 443 993 995 5223 8443 8883 9243 ];
> +          };
> +        };

The only reference I can find is this github issue: https://github.com/elastic/beats/pull/3518, the dictionary style should've been removed in 7.0.0 but for some reason it still works, but throws that warning message. It was apparently deprecated already by 6.0.0. Apparently it was done so that you can define the same protocol analyzer several times, to get different settings, i.e. if you want one for regular HTTP and one for REST endpoints, like elasticsearch endpoint and so, which the dictionary style didn't allow because of merging.
