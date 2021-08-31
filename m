From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulumi: added support for aarch64-darwin and added script to help fetch latest plugins version
Date: Tue, 31 Aug 2021 14:58:51 +0000
Message-ID: <134624.c909317605@nixpkgs.nixlore.dev>
In-Reply-To: <134624@nixpkgs.nixlore.dev>
References: <134624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134624#issuecomment-909317605
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late reply, thank you for this! The helper script actually works on Mac OS X and is similar to my own script I've been using (but not sharing as it is quite ugly), and it works faster too:

```
anton@Antons-MacBook-Pro:~/nixpkgs/pkgs/tools/admin/pulumi> anton-pulumi-pkgversions 
anton-pulumi-pkgversions 
auth0=2.2.0
aws=4.18.0
azure=4.16.0
azure-native=1.24.0
azuread=4.3.0-9-g97220d3
cloudflare=3.4.0
consul=3.2.0
datadog=4.0.0-1-g2420419
digitalocean=4.6.0
docker=3.0.0-7-gd3121e5
equinix-metal=2.0.0-2-gd73f95c
gcp=5.18.0
github=4.3.0
gitlab=4.2.0
hcloud=1.3.0
kubernetes=3.6.3
libvirt=0.1.0
linode=3.3.1
mailgun=3.1.0
mysql=3.0.0-2-gc140a19
openstack=3.3.0
packet=3.2.2-3-g2d72d0c
policy=1.3.0-2-gbe2c236
postgresql=3.1.0
random=4.2.0-4-gea17100
tls=4.0.0-3-g0f8f089
vault=4.3.0
vsphere=4.0.1
anton@Antons-MacBook-Pro:~/nixpkgs/pkgs/tools/admin/pulumi> ./get_latest_plugins.sh 
./get_latest_plugins.sh 
    "auth0=v2.2.0"
    "aws=v4.18.0"
    "cloudflare=v3.4.0"
    "consul=v3.2.0"
    "datadog=v4.0.0"
    "digitalocean=v4.6.0"
    "docker=v3.0.0"
    "equinix-metal=v2.0.0"
    "gcp=v5.18.0"
    "github=v4.3.0"
    "gitlab=v4.2.0"
    "hcloud=v1.3.0"
    "kubernetes=v3.6.3"
    "linode=v3.3.1"
    "mailgun=v3.1.0"
    "mysql=v3.0.0"
    "openstack=v3.3.0"
    "postgresql=v3.1.0"
    "random=v4.2.0"
    "vault=v4.3.0"
    "vsphere=v4.0.1"
```

The only problem is it periodically returns null versions with:

```
{
  "message": "API rate limit exceeded for 204.111.113.29. (But here's the good news: Authenticated requests get a higher rate limit. Check out the documentation for more details.)",
  "documentation_url": "https://docs.github.com/rest/overview/resources-in-the-rest-api#rate-limiting"
}
```

But that can be dealt with.
