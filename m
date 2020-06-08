From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: InfluxDB NixOS module uses `systemd.tmpfiles` for the datadir
Date: Mon, 08 Jun 2020 15:54:58 +0000
Message-ID: <89815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89815
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more of a call for discussion then a bug report.

The NixOS module for InfluxDB uses `systemd.tmpfiles` for InfluxDB's datadir:

```
  config = mkIf config.services.influxdb.enable {

    systemd.tmpfiles.rules = [
      "d '${cfg.dataDir}' 0770 ${cfg.user} ${cfg.group} - -"
    ];
```

I think this is wrong, as per https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html:

> tmpfiles.d configuration files provide a generic mechanism to define the creation of regular files, directories, pipes, and device nodes, adjustments to their access mode, ownership, attributes, quota assignments, and contents, and finally their time-based removal. It is mostly commonly used for volatile and temporary files and directories (such as those located under /run, /tmp, /var/tmp, the API file systems such as /sys or /proc, as well as some other directories below /var).

Thus, it seems wrong to use `tmpfiles.d` for this purpose. However, I see that just using `d` option without Age seems as a safe option. Nevertheless, for us that rely on mounting external volumes on the box, this might be problematic, as `tmpfiles.d` might get executed before the mount is done. Maybe a better option is to rely on `preStart` for these kinds of actions?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89815
