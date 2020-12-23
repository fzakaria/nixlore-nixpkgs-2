From: "vakili" <vakili@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tarsnap service fails on restore (can't update time)
Date: Wed, 23 Dec 2020 08:27:45 +0000
Message-ID: <107447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107447
X-GitHub-Login: vakili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to use the [Tarsnap service](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/backup/tarsnap.nix) with the following configuration:

```nix
services.tarsnap = {
  enable = true;
  archives = { test = { verbose=true; directories = [ "/home/infty/testdir" ]; };
  };
};
```

Running `systemctl start tarsnap-test.service` works as expected, but `systemctl start tarsnap-restore-test.service` fails, and `systemctl status tarsnap-restore-test.service` yields the following output

```
tarsnap-restore-test-start[18043]: x home/infty/testdir/: Can't set user=1001/group=100 for home/infty/testdirCan't update time for home/infty/testdir
tarsnap-restore-test-start[18043]: tarsnap: Error exit delayed from previous errors.
arsnap-restore-test.service: Main process exited, code=exited, status=1/FAILURE
tarsnap-restore-test.service: Failed with result 'exit-code'.
Failed to start Tarsnap restore 'test'.
```

The error message "can't update time [...]" can be traced to [this branch in the tarsnap code](https://github.com/Tarsnap/tarsnap/blob/406578732c2170b747ce0df8dfec63b648839790/libarchive/archive_write_disk.c#L1925).

The behavior of the _restore_ service is specified in `tarsnap.nix`:
```nix
        script = let
          tarsnap = ''tarsnap --configfile "/etc/tarsnap/${name}.conf"'';
          lastArchive = ''$(${tarsnap} --list-archives | sort | tail -1)'';
          run = ''${tarsnap} -x -f "${lastArchive}" ${optionalString cfg.verbose "-v"}'';
```

And (surprisingly to me) `sudo tarsnap -x -f test-20201223075139 --keyfile /root/tarsnap.key` works as expected, i.e. it creates a new directory with the archived contents.


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: services.tarsnap
# a list of nixos modules affected by the problem
module: tarsnap
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107447
