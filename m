From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME's systemd hardening conf make cert renewal fails for webroots outside of `/var/lib/acme`
Date: Sun, 26 Jun 2022 04:03:24 +0000
Message-ID: <139310.c1166412685@nixpkgs.nixlore.dev>
In-Reply-To: <139310@nixpkgs.nixlore.dev>
References: <139310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139310#issuecomment-1166412685
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work, but I have a similar issue. Seems a regression occurs.

Here is the log:

``` console
× acme-test.domain.com.service - Renew ACME certificate for test.domain.com
     Loaded: loaded (/etc/systemd/system/acme-test.domain.com.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Sun 2022-06-26 00:00:00 CST; 53ms ago
TriggeredBy: ● acme-test.domain.com.timer
    Process: 200000 ExecStart=/nix/store/hash-unit-script-acme-test.domain.com-start/bin/acme-test.domain.com-start (code=exited, status=226/NAMESPACE)
   Main PID: 200000 (code=exited, status=226/NAMESPACE)
         IP: 0B in, 0B out
        CPU: 9ms

Jun 26 00:00:00 hostname systemd[1]: Starting Renew ACME certificate for test.domain.com...
Jun 26 00:00:00 hostname systemd[200000]: acme-test.domain.com.service: Failed to set up mount namespacing: /run/systemd/unit-root/var/lib/non-existing-dir: No such file or directory
Jun 26 00:00:00 hostname systemd[200000]: acme-test.domain.com.service: Failed at step NAMESPACE spawning /nix/store/hash-unit-script-acme-test.domain.com-start/bin/acme-test.domain.com-start: No such file or directory
Jun 26 00:00:00 hostname systemd[1]: acme-test.domain.com.service: Main process exited, code=exited, status=226/NAMESPACE
Jun 26 00:00:00 hostname systemd[1]: acme-test.domain.com.service: Failed with result 'exit-code'.
Jun 26 00:00:00 hostname systemd[1]: Failed to start Renew ACME certificate for test.domain.com.
```

Here is my config:

``` nix
{
    security.acme.certs."test.domain.com" = {
      email = "not@a.real.email";
      server = "https://acme-staging-v02.api.letsencrypt.org/directory";
      webroot = "/var/lib/non-existing-dir";
    };
  }
```

If I set `webroot` to `/var/lib/acme/acme-challenge`, it works well. But if I set `webroot` to a non-existing dir like `/var/lib/non-existing-dir`, error occurs.

In addition, a non-existing `webroot` will make all other services whose `webroot` is under `/var/lib/acme` fail. The reason may be that all services have `ReadWritePaths=/var/lib/non-existing-dir` due to `ReadWritePaths = commonServiceConfig.ReadWritePaths ++ webroots;`.
