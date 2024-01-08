From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: can't get machine FQDN when resolved is enabled
Date: Mon, 08 Jan 2024 17:45:04 +0000
Message-ID: <132646.c1881551992@nixpkgs.nixlore.dev>
In-Reply-To: <132646@nixpkgs.nixlore.dev>
References: <132646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132646#issuecomment-1881551992
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 23.11 with

```nix
networking.hostName = "nixos";
networking.domain = "lan";
systemd.network.enable = true;
```

I get:

``` shell
$ hostname
nixos

$ hostname -f
localhost
```

Fedora 39 has `files` first.  more specifically:

```
hosts:      files myhostname resolve [!UNAVAIL=return] dns
```

RedHat is a large contributor to systemd, uses it in their distribution and [recommends it ](https://github.com/systemd/systemd/issues/23662#issuecomment-1152955163)

I made `files` first and `hostname -f` returns `nixos.lan` as expected.  I also removed `[!UNAVAIL=return]` as it caused my pings to shortnames of my `resolved.domains` to time out and falsely claim they didn't exist.
