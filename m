From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Fri, 18 Dec 2020 00:10:06 +0000
Message-ID: <105739.rc545487995@nixpkgs.nixlore.dev>
In-Reply-To: <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r545487995
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -0,0 +1,74 @@
> [...]
> +  ##### implementation
> +  config = mkIf cfg.enable {
> +    environment = {
> +      etc."nomad.json".source = format.generate "nomad.json" cfg.settings;
> +      systemPackages = [ cfg.package ];
> +    };
> +
> +    systemd.services.nomad = {

I think that we will need the ability to add packages to the `path` of the unit. Additionally there's a default set of packages that need to be there.

If the nomad service is running in client mode, then `iproute`, `iptables` and `coreutils` are necessary (and so is running with `dropPrivileges = false` though you could probably provide a list of capabilities that nomad needs if you wanted to get fancy). `coreutils` appears to already be in `PATH` when I inspect the unit.

There's also the case when a nomad client is launching tasks with the docker driver, pulling images from a private registry. Nomad supports this use case using a client configuration setting:

```
plugin "docker" {
  config {
    auth {
      # Nomad will prepend "docker-credential-" to the helper value and call
      # that script name.
      helper = "ecr-login"
    }
  }
}
```
(https://www.nomadproject.io/docs/drivers/docker#authentication)

How about a config option `extraPackages` that gets appended to the default list of `[iproute iptables]`? I could also see an argument for including `cni-plugins` by default but nomad also functions fine without those.
