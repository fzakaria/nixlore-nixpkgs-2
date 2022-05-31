From: "JasonWoof" <JasonWoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php drops mysqli plugin after several httpd reloads
Date: Tue, 31 May 2022 18:51:20 +0000
Message-ID: <175630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175630
X-GitHub-Login: JasonWoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
after several times doing this: `systemctl reload httpd`
php no longer has mysqli support, i.e. it no longer shows in phpinfo() and functions like mysqli_report() are no longer defined.

Note the difference between "reload" and "restart".

Several _reloads_ break it. One _restart_ gets it working again.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `seq 1 40 | while read x; do systemctl reload httpd; done`
2. `echo "<?php mysqli_report(0); print 'OK';" > /your/web/root/test.php`
3. `curl http://localhost/test.php`

### Expected behavior
curl should output "OK".

The number of reloads it takes to break php+mysql varies. Perhaps it takes (on average) less reloads with a larger httpd.conf, so if you have trouble reproducing, perhaps try a few hundred reloads.

Please let me know if you have trouble reproducing and I'll work on creating a simpler test case where I can publish my full configuration.nix

### Additional context
I have 24 virtualhosts configured, all with acme. I'm seeing an httpd reload on average about once per hour, so php breaks about once per day. I can see httpd reload with: `systemctl status -n 200 httpd`

I suspect that the acme timers are causing a lot of unnecessary httpd reloads, but that's a separate issue.

### Notify maintainers
@winterqt @aanderse

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.342.a634c8f6c1f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(jasonwoof): `"nixos-21.11, nixpkgs"`
 - channels(root): `"nixos-22.05.342.a634c8f6c1f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
This is running on a $5/month Linode.

Here's how I configure apache/php:
```    services.httpd = {
        enable = true;
        adminAddr = "webmaster@example.org";
        enablePHP = true;
        phpPackage = pkgs.php80.buildEnv {
            extensions = ({ enabled, all }: enabled ++ (with all; [
                mysqli
                gd
            ]));
            extraConfig = ''
                post_max_size = 250M
                upload_max_filesize = 200M
            '';
        };
    };
```
my 24 virtualhosts all have:
```
            addSSL = true;
            enableACME = true;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175630
