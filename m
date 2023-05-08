From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Build tests in Linux VM
Date: Mon, 08 May 2023 11:09:30 +0000
Message-ID: <230425.c1538186437@nixpkgs.nixlore.dev>
In-Reply-To: <230425@nixpkgs.nixlore.dev>
References: <230425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230425#issuecomment-1538186437
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This already gets quite far, nice!

```

Summary of Failures:

 405/1146 systemd / udev-test                                                  FAIL            56.92s   exit status 1
 418/1146 systemd / test-systemctl-enable                                      FAIL             2.62s   exit status 2
 419/1146 systemd / test-systemd-tmpfiles                                      FAIL             0.94s   exit status 1
 429/1146 systemd:journal / test-journal-init                                  FAIL             0.02s   killed by signal 6 SIGABRT
 464/1146 systemd:journal / test-journal-flush                                 FAIL             0.02s   killed by signal 6 SIGABRT
 499/1146 systemd:tmpfiles / test-offline-passwd                               FAIL             0.02s   killed by signal 6 SIGABRT
 500/1146 systemd:xdg-autostart-generator / test-xdg-autostart                 FAIL             0.02s   killed by signal 11 SIGSEGV
 525/1146 systemd:test / test-copy                                             FAIL             0.02s   killed by signal 6 SIGABRT
 552/1146 systemd:test / test-execve                                           FAIL             0.02s   exit status 1
 555/1146 systemd:test / test-xattr-util                                       FAIL             0.02s   killed by signal 6 SIGABRT
 558/1146 systemd:test / test-fs-util                                          FAIL             0.02s   killed by signal 6 SIGABRT
 568/1146 systemd:test / test-os-util                                          FAIL             0.02s   killed by signal 6 SIGABRT
 569/1146 systemd:test / test-libcrypt-util                                    FAIL             0.02s   killed by signal 6 SIGABRT
 572/1146 systemd:test / test-specifier                                        FAIL             0.02s   killed by signal 6 SIGABRT
 581/1146 systemd:test / test-user-util                                        FAIL             0.02s   killed by signal 6 SIGABRT
 586/1146 systemd:test / test-path-lookup                                      FAIL             0.02s   killed by signal 6 SIGABRT
 596/1146 systemd:test / test-namespace                                        FAIL             0.02s   killed by signal 6 SIGABRT
 598/1146 systemd:test / test-install-root                                     FAIL             0.02s   killed by signal 6 SIGABRT
 603/1146 systemd:test / test-loop-block                                       FAIL             0.02s   killed by signal 6 SIGABRT
 624/1146 systemd:test / test-time-util                                        FAIL             0.02s   killed by signal 6 SIGABRT
 633/1146 systemd:test / test-date                                             FAIL             0.02s   killed by signal 6 SIGABRT
 638/1146 systemd:test / test-calendarspec                                     FAIL             0.02s   killed by signal 6 SIGABRT
 655/1146 systemd:test / test-path-util                                        FAIL             0.03s   killed by signal 6 SIGABRT
1131/1146 systemd:dist-check / check-help-systemd-hwdb                         FAIL             0.06s   exit status 1

Ok:                 1089
Expected Fail:      0   
Fail:               24  
Unexpected Pass:    0   
Skipped:            33  
Timeout:            0   

Full log written to /tmp/source/build/meson-logs/testlog.txt
FAILED: meson-internal__test 
/nix/store/1dbjay5cf6ids9ya68vb9isjcigx47n9-meson-1.1.0/bin/meson test --no-rebuild --print-errorlogs
ninja: build stopped: subcommand failed.
[ 2040.348943] reboot: Power down
```

Do you plan fixing the rest of it? I think it'd be a good idea to have this :+1:
