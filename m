From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: (Initial) Generation of multiple certs can be triggered concurrently, causing high system load
Date: Mon, 12 Jun 2023 18:49:54 +0000
Message-ID: <232505.c1587889374@nixpkgs.nixlore.dev>
In-Reply-To: <232505@nixpkgs.nixlore.dev>
References: <232505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232505#issuecomment-1587889374
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**TL;DR:** I ran a heavily-restricted (120MiB memory limit) concurrent generation of 25 certs. 2 of them failed. Is this a relevant edge case of too few resources we want to neglect and allow failures?

As an experiment, I ran an experiment with 25 concurrent certs, all running within the same slice restricted by the following resource limits:

```nix
      systemd.slices.nixosAcme.sliceConfig = {
        StartupCPUWeight = 20;  # default is 100, range is 1-1000, lower means fewer resources.
        # do wen need CPUQuota as well?
        MemoryHigh = "100M";
        MemoryMax = "120M";
      };
```

The good thing is, that the system did not appear to become overloaded. Note that I did not (yet) run another actual load-generating service at the same time that competes for the same resources, but despite the rather strict memory limit of 100MiB – until processes are slowed down – or 120MiB – until they are OOM-killed – the acme services were able to fully utilise the single (virtual) CPU core.

![Grafana VM stats](https://github.com/NixOS/nixpkgs/assets/104593071/01acba7c-8e7d-4997-b973-fe466bc3709e)


The not-so-good result is, that **two of the certificates failed due to timeouts**:

```
root@test71 ~ # systemctl status acme-domain16.test.fcio.net.service
× acme-domain16.test.fcio.net.service - Renew ACME certificate for domain16.test.fcio.net
     Loaded: loaded (/etc/systemd/system/acme-domain16.test.fcio.net.service; linked; preset: enabled)
     Active: failed (Result: exit-code) since Mon 2023-06-12 19:39:58 CEST; 2min 0s ago
TriggeredBy: ● acme-domain16.test.fcio.net.timer
    Process: 3658033 ExecStart=/nix/store/a43d0falm2w5ic2ca3nwb4zif6y9hjn3-unit-script-acme-domain16.test.fcio.net-start/bin/acme-domain16.test.fcio.net-start (code=exited, status=10)
   Main PID: 3658033 (code=exited, status=10)
         IP: 4.1K in, 1.0K out
        CPU: 402ms
```

```text
Jun 12 19:38:48 test71 acme-domain16.test.fcio.net-start[3658033]: + lego --accept-tos --path . -d domain16.test.fcio.net --email admin@flyingcircus.io --key-type ec256 --http --http.webroot /var/lib/acme/.challenges --server https://acme-staging-v02.api.letsencrypt.org/directory run
Jun 12 19:39:28 test71 acme-domain16.test.fcio.net-start[3658085]: 2023/06/12 19:39:28 Could not create client: get directory at 'https://acme-staging-v02.api.letsencrypt.org/directory': Get "https://acme-staging-v02.api.letsencrypt.org/directory": net/http: TLS handshake timeout
Jun 12 19:39:28 test71 acme-domain16.test.fcio.net-start[3658033]: + echo Failed to fetch certificates. This may mean your DNS records are set up incorrectly. Selfsigned certs are in place and dependant services will still start.
Jun 12 19:39:28 test71 acme-domain16.test.fcio.net-start[3658033]: Failed to fetch certificates. This may mean your DNS records are set up incorrectly. Selfsigned certs are in place and dependant services will still start.
Jun 12 19:39:28 test71 acme-domain16.test.fcio.net-start[3658033]: + exit 10
```

Not that the DNS-records are actually fine and re-running the service succesfully generates a certificate. The `net/http: TLS handshake timeout` is a result of the applied resource restrictions instead.
The failing cert is not being retried immediately and thus remains missing until the next daily timer run.


So what does this mean for the feasability of resource restrictions for ACME service runs?
To be fair, 25 concurrent certificates combined with just 100-120MiB of RAM might be not that common. More acceptable limits like 20% (MemoryHigh) and 25% (MemoryMax) on the same machine (2GiB RAM + 2GiB swap) make all certificate services succeed without any failures.
But on the other hand this shows that resource limits are at best a partial mitigation for the issue of too many concurrent runs, while pursuing the approach of (partially) serialising service execution order with locks will probably always work.

What do you think of these result?
