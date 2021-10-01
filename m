From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Journalbeat Kibana dashboard fails to load
Date: Fri, 01 Oct 2021 10:57:43 +0000
Message-ID: <140141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140141
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hello,

Journalbeat Kibana dashboard fails to load with the following.

```Oct 01 12:59:15 fermat systemd[1]: Starting Journalbeat log shipper...
Oct 01 12:59:15 fermat systemd[1]: journalbeat.service: Consumed 354ms CPU time, received 10.1K IP traffic, sent 150.7K IP traffic.
Oct 01 12:59:15 fermat systemd[1]: Stopped Journalbeat log shipper.
Oct 01 12:59:15 fermat systemd[1]: journalbeat.service: Scheduled restart job, restart counter is at 3.
Oct 01 12:59:15 fermat systemd[1]: journalbeat.service: Consumed 354ms CPU time, received 10.1K IP traffic, sent 150.7K IP traffic.
Oct 01 12:59:15 fermat systemd[1]: journalbeat.service: Failed with result 'exit-code'.
Oct 01 12:59:15 fermat systemd[1]: journalbeat.service: Main process exited, code=exited, status=1/FAILURE
Oct 01 12:59:15 fermat journalbeat[2565502]: ERROR instance/beat.go:956 Exiting: Error importing Kibana dashboards: fail to import the dashboards in Kibana: Error importing directory /nix/store/r1j45cyd40k475v813fa73rgcrzdj2r7-journalbeat-7.10.2/bin/kibana: No directory /nix/store/r1j45cyd40k475v813fa73rgcrzdj2r7-journalbeat-7.10.2/bin/kibana/7
Oct 01 12:59:15 fermat journalbeat[2565502]: INFO instance/beat.go:452 journalbeat stopped.
Oct 01 12:59:15 fermat journalbeat[2565502]: INFO [monitoring] log/log.go:131 Stopping metrics logging.
Oct 01 12:59:15 fermat journalbeat[2565502]: Exiting: Error importing Kibana dashboards: fail to import the dashboards in Kibana: Error importing directory /nix/store/r1j45cyd40k475v813fa73rgcrzdj2r7-journalbeat-7.10.2/bin/kibana: No directory /nix/store/r1j45cyd40k475v813fa73rgcrzdj2r7-journalbeat-7.10.2/bin/kibana/7
```

I'm running journalbeat7, logstash7-oss, elasticsearch7-oss, kibana7-oss, tried to enable setup.dashboards.enabled: true in journalbeat config yet no luck. Any ideas?

ping @NeQuissimus 

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.5, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre319562.c21ba4f7bb4"`
 - channels(void): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140141
