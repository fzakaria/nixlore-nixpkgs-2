From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nextcloud: fix ldap integration
Date: Sat, 24 Oct 2020 17:00:37 +0000
Message-ID: <101553.c715996695@nixpkgs.nixlore.dev>
In-Reply-To: <101553@nixpkgs.nixlore.dev>
References: <101553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101553#issuecomment-715996695
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I'm not sure if I'm missing something, but it doesn't seem to properly fix the original LDAP issue. I built a VM from your branch (rev c403ed445dbd3cf7f23d86ba0b8b35e8b9f10442) with the following config:

``` nix
# cat vm.nix
{
  snens = { lib, pkgs, config, ... }: {
    networking.firewall.allowedTCPPorts = [ 80 ];
    services.nextcloud = {
      enable = true;
      hostName = "localhost";
      config = {
        adminpass = "root";
      };
    };
  };
}
```

And started it like this:

```
$ nixos-build-vms -I nixpkgs=$(pwd) vm.nix
$ QEMU_NET_OPTS=hostfwd=tcp::8080-:80 ./result/bin/nixos-run-vms
```

When I try to configure LDAP auth in the VM, I still get the following error:

```
snens # [  102.003163] nginx[739]: 2020/10/24 16:58:03 [error] 739#739: *92 FastCGI sent in stderr: "PHP message: PHP Fatal error:  Uncaught Error: Class 'OC_JSON' not found in /nix/store/5ybb1r22wxqv92ix92igqp7ysvlyy1wx-nextcloud-20.0.1/apps/user_ldap/ajax/getConfiguration.php:30
snens # [  102.008149] nginx[739]: Stack trace:
snens # [  102.009502] nginx[739]: #0 {main}
snens # [  102.010688] nginx[739]:   thrown in /nix/store/5ybb1r22wxqv92ix92igqp7ysvlyy1wx-nextcloud-20.0.1/apps/user_ldap/ajax/getConfiguration.php on line 30" while reading response header from upstream, client: 10.0.2.2, server: localhost, request: "POST /apps/user_ldap/ajax/getConfiguration.php HTTP/1.1", upstream: "fastcgi://unix:/run/phpfpm/nextcloud.sock:", host: "localhost:8080"
```
