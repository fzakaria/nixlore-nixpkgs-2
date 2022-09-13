From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ddclient preventing systemd Bootup finish
Date: Tue, 13 Sep 2022 19:21:13 +0000
Message-ID: <191105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191105
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using ddclient prevents systemd from finishing boot.

Checking blame shows boot unfinished.

```
# systemd-analyze blame
Bootup is not yet finished (org.freedesktop.systemd1.Manager.FinishTimestampMonotonic=0).
Please try again later.
Hint: Use 'systemctl list-jobs' to see active jobs

# systemctl list-jobs
JOB UNIT              TYPE  STATE
2   multi-user.target start waiting
88  ddclient.service  start running
1   graphical.target  start waiting

3 jobs listed.
```

### Steps To Reproduce
My ddclient config. When I change ddclient.enable to false, then systemd boot completes.
```
  services.ddclient.enable = true;
  services.ddclient.interval = "60min";
  services.ddclient.extraConfig =
  ''
    daemon=1800
    use=web, web=checkip.dynu.com/, web-skip='IP Address'
    protocol=dyndns2
    server=api.dynu.com
    login=xxxx
    password='"xxxx'
    xxxx.dynu.com
  '';
```

If any further information is needed, then please request.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191105
