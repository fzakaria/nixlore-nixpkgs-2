From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Wed, 07 Oct 2020 19:12:53 +0000
Message-ID: <93450.rc501249468@nixpkgs.nixlore.dev>
In-Reply-To: <93450.rc500105762@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.rc500105762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r501249468
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
> @@ -108,46 +171,25 @@ let
> [...]
> -    </transcoding>
> +${transcodingConfig}
> +
>    </config>
> -  '';
> +'';
> +  defaultFirewallRules = {
> +    allowedUDPPorts = [ 1900 cfg.port ];

yes, indeed. 

I triple-checked. It seems there is nothing we can do about it (according to my understanding of the doc [1]).

Quoting:
```
You should also make sure that your firewall is not blocking port UDP port 1900 (required for SSDP) and UDP/TCP port of Gerbera. By default Gerbera will select a free port starting with 49152, however you can specify a port of your choice in the configuration file.
```

[1] http://docs.gerbera.io/en/latest/run.html?highlight=udp%20port#network-setup
