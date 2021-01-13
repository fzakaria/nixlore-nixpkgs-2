From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Wed, 13 Jan 2021 03:49:12 +0000
Message-ID: <105739.c759186552@nixpkgs.nixlore.dev>
In-Reply-To: <105739@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#issuecomment-759186552
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lovesegfault I've taken the liberty to push some `fixup` commits into this PR that address many of the issues found above.

Please have a look at the changes; then we can squash them.

Using the fixed module, I've managed to get nomad started and it runs docker images fine, with this config:

```nix
{
  services.nomad = {

    enable = true;
    settings = {
      data_dir = "/var/lib/${config.systemd.services.nomad.serviceConfig.StateDirectory}";
      server = {
        enabled = true;
        bootstrap_expect = 1; # for demo; no fault tolerance
      };
      client = {
        enabled = true;
        network_speed = 1000; # Mbit/s
      };
    };
  };
}
```

I believe we should default `enableDocker = true;` as I've done here now, because the [official Nomad tutorial](https://learn.hashicorp.com/tutorials/nomad/get-started-jobs?in=nomad/get-started) uses docker as an example.

The example above includes `network_speed = 1000; # Mbit/s` because that's also in the official tutorial, but it seems to be either no longer used, or undocumented; I've pointed that out upstream: https://github.com/hashicorp/nomad/issues/9385#issuecomment-759154171
