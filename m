From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] searx: allow running on priviledged ports.
Date: Mon, 29 Jun 2020 21:49:34 +0000
Message-ID: <91587.rc447274230@nixpkgs.nixlore.dev>
In-Reply-To: <91587.patch.572af759df70@nixpkgs.nixlore.dev>
References: <91587@nixpkgs.nixlore.dev> <91587.patch.572af759df70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91587#discussion_r447274230
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -66,6 +64,9 @@ in
>          serviceConfig = {
>            User = "searx";
>            ExecStart = "${cfg.package}/bin/searx-run";
> +          StateDirectory = "searx";
> +          # Allow running the service on priviledged ports.
> +          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];

I'm not sure if we want to raise that capability for everyone using searx (AFAICS we don't do it that often for web-services atm).

If you prefer that kind of solution you can still modify the service in your `configuration.nix`:

```nix
{
  services.searx.enable = true;
  systemd.services.searx.serviceConfig.AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
}
```
