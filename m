From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: nginx-http3 test
Date: Sun, 01 May 2022 19:43:39 +0000
Message-ID: <169105.c1114319145@nixpkgs.nixlore.dev>
In-Reply-To: <169105@nixpkgs.nixlore.dev>
References: <169105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169105#issuecomment-1114319145
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test now fails for me; `nix build github:izorkin/nixpkgs/init-tests-curl#nixosTests.nginx-http3`

Log
```
vm-test-run-nginx-http3> ca # [   10.896997] systemd[1]: Finished Extra networking commands..
vm-test-run-nginx-http3> server # sh: cannot set terminal process group (-1): Inappropriate ioctl for device
vm-test-run-nginx-http3> server # sh: no job control in this shell
vm-test-run-nginx-http3> ca # [   10.905990] systemd[1]: Reached target Network.
vm-test-run-nginx-http3> ca # [   10.916855] systemd[1]: Reached target Network is Online.
vm-test-run-nginx-http3> ca # [   10.926196] systemd[1]: Started step-ca service.
vm-test-run-nginx-http3> ca # [   10.938912] nscd[764]: 764 monitoring file `/etc/nsswitch.conf` (8)
vm-test-run-nginx-http3> ca # [   10.944936] nscd[764]: 764 monitoring directory `/etc` (2)
vm-test-run-nginx-http3> ca # [   10.952445] nscd[764]: 764 monitoring file `/etc/passwd` (1)
vm-test-run-nginx-http3> ca # [   10.967979] systemd[1]: Starting Permit User Sessions...
vm-test-run-nginx-http3> server # [   10.826001] dhcpcd[605]: eth0: Router Advertisement from fe80::2
vm-test-run-nginx-http3> server # [   10.829241] dhcpcd[605]: eth0: adding address fec0::5054:ff:fe12:3456/64
vm-test-run-nginx-http3> server # [   10.833042] dhcpcd[605]: eth0: adding route to fec0::/64
vm-test-run-nginx-http3> server # [   10.837069] dhcpcd[605]: eth0: adding default route via fe80::2
vm-test-run-nginx-http3> ca # [   10.996253] nscd[764]: 764 monitoring directory `/etc` (2)
vm-test-run-nginx-http3> ca # [   11.011596] nscd[764]: 764 monitoring file `/etc/nsswitch.conf` (8)
vm-test-run-nginx-http3> ca # [   11.031212] nscd[764]: 764 monitoring directory `/etc` (2)
vm-test-run-nginx-http3> ca # [   11.049835] systemd[1]: Finished Permit User Sessions.
vm-test-run-nginx-http3> ca # [   11.072684] nscd[764]: 764 monitoring file `/etc/group` (3)
vm-test-run-nginx-http3> ca # [   11.085409] systemd[1]: Started Getty on tty1.
vm-test-run-nginx-http3> ca # [   11.095226] nscd[764]: 764 monitoring directory `/etc` (2)
vm-test-run-nginx-http3> ca # [   11.103672] systemd[1]: Reached target Login Prompts.
vm-test-run-nginx-http3> ca # [   11.113963] systemd[1]: Reached target Multi-User System.
vm-test-run-nginx-http3> ca # [   11.124071] systemd[1]: Startup finished in 4.481s (kernel) + 6.581s (userspace) = 11.062s.
vm-test-run-nginx-http3> server # [   11.107526] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
vm-test-run-nginx-http3> server # [   11.174448] dhcpcd[605]: eth0: soliciting a DHCP lease
vm-test-run-nginx-http3> server # [   11.393681] NET: Registered PF_PACKET protocol family
vm-test-run-nginx-http3> (finished: waiting for unit step-ca.service, in 11.92 seconds)
vm-test-run-nginx-http3> ca: waiting for TCP port 8443
vm-test-run-nginx-http3> server # [   11.235905] dhcpcd[605]: eth0: offered 10.0.2.15 from 10.0.2.2
vm-test-run-nginx-http3> server # [   11.241621] dhcpcd[605]: eth0: leased 10.0.2.15 for 86400 seconds
vm-test-run-nginx-http3> server # [   11.251065] dhcpcd[605]: eth0: adding route to 10.0.2.0/24
vm-test-run-nginx-http3> server # [   11.259769] dhcpcd[605]: eth0: adding default route via 10.0.2.2
vm-test-run-nginx-http3> server # [   11.483941] ppdev: user-space parallel port driver
vm-test-run-nginx-http3> server # [   11.521714] nscd[704]: 704 monitored file `/etc/resolv.conf` was written to
vm-test-run-nginx-http3> ca # [   11.712943] systemd-udevd[497]: vtcon1: Process '/nix/store/nbh44x952xhivydhgi5a7bgvnb6l35b1-systemd-250.4/lib/systemd/systemd-vconsole-setup' failed with exit code 1.
vm-test-run-nginx-http3> server # [   11.577448] systemd[1]: Stopping Name Service Cache Daemon...
vm-test-run-nginx-http3> ca # [   11.733701] systemd-udevd[579]: vtcon0: Process '/nix/store/nbh44x952xhivydhgi5a7bgvnb6l35b1-systemd-250.4/lib/systemd/systemd-vconsole-setup' failed with exit code 1.
vm-test-run-nginx-http3> server # [   11.584756] systemd[1]: nscd.service: Deactivated successfully.
vm-test-run-nginx-http3> server # [   11.588605] systemd[1]: Stopped Name Service Cache Daemon.
vm-test-run-nginx-http3> server # [   11.628527] systemd[1]: Starting Name Service Cache Daemon...
vm-test-run-nginx-http3> server # [   11.673499] nscd[872]: 872 monitoring file `/etc/passwd` (1)
vm-test-run-nginx-http3> server # [   11.676447] nscd[872]: 872 monitoring directory `/etc` (2)
vm-test-run-nginx-http3> server # [   11.685042] nscd[872]: 872 monitoring file `/etc/group` (3)
vm-test-run-nginx-http3> server # [   11.700307] nscd[872]: 872 monitoring directory `/etc` (2)
vm-test-run-nginx-http3> server # [   11.711112] nscd[872]: 872 monitoring file `/etc/hosts` (4)
vm-test-run-nginx-http3> server # [   11.717380] systemd[1]: Started Name Service Cache Daemon.
vm-test-run-nginx-http3> server # [   11.727014] nscd[872]: 872 monitoring directory `/etc` (2)
vm-test-run-nginx-http3> server # [   11.736816] nscd[872]: 872 monitoring file `/etc/resolv.conf` (5)
vm-test-run-nginx-http3> server # [   11.757262] nscd[872]: 872 monitoring directory `/etc` (2)
vm-test-run-nginx-http3> server # [   11.768442] dhcpcd[598]: Failed to reload-or-try-restart ntpd.service: Unit ntpd.service not found.
vm-test-run-nginx-http3> server # [   11.782019] dhcpcd[598]: Failed to reload-or-try-restart openntpd.service: Unit openntpd.service not found.
vm-test-run-nginx-http3> server # [   11.788094] dhcpcd[598]: Failed to reload-or-try-restart chronyd.service: Unit chronyd.service not found.
vm-test-run-nginx-http3> server # [   11.796021] nscd[872]: 872 monitoring file `/etc/services` (6)
vm-test-run-nginx-http3> server # [   11.802613] nginx-pre-start[818]: nginx: the configuration file /nix/store/hqgnf9cbsrxgs2m7541d3myhwhrgc5rc-nginx.conf syntax is ok
vm-test-run-nginx-http3> server # [   11.812941] nginx-pre-start[818]: nginx: configuration file /nix/store/hqgnf9cbsrxgs2m7541d3myhwhrgc5rc-nginx.conf test is successful
vm-test-run-nginx-http3> server # [   11.822518] systemd[1]: Started DHCP Client.
vm-test-run-nginx-http3> server # [   11.828876] nscd[872]: 872 monitoring directory `/etc` (2)
vm-test-run-nginx-http3> server # [   11.833939] systemd[1]: Reached target Network is Online.
vm-test-run-nginx-http3> server # [   11.839298] nscd[872]: 872 monitoring file `/etc/netgroup` (7)
vm-test-run-nginx-http3> server # [   11.845100] nscd[872]: 872 monitoring directory `/etc` (2)
vm-test-run-nginx-http3> server # [   11.850273] nscd[872]: 872 monitoring file `/etc/nsswitch.conf` (8)
vm-test-run-nginx-http3> server # [   11.856735] nscd[872]: 872 monitoring directory `/etc` (2)
vm-test-run-nginx-http3> server # [   11.863834] nscd[872]: 872 monitoring file `/etc/nsswitch.conf` (8)
vm-test-run-nginx-http3> server # [   11.879841] nscd[872]: 872 monitoring directory `/etc` (2)
vm-test-run-nginx-http3> server # [   11.887711] systemd[1]: Started Nginx Web Server.
vm-test-run-nginx-http3> server # [   11.891085] nscd[872]: 872 monitoring file `/etc/nsswitch.conf` (8)
vm-test-run-nginx-http3> server # [   11.901150] systemd[1]: Starting Renew ACME certificate for site.local...
vm-test-run-nginx-http3> server # [   11.914821] nscd[872]: 872 monitoring directory `/etc` (2)
vm-test-run-nginx-http3> server # [   11.920415] nscd[872]: 872 monitoring file `/etc/nsswitch.conf` (8)
vm-test-run-nginx-http3> server # [   11.929740] nscd[872]: 872 monitoring directory `/etc` (2)
vm-test-run-nginx-http3> server # [   11.934965] nscd[872]: 872 monitoring file `/etc/nsswitch.conf` (8)
vm-test-run-nginx-http3> server # [   11.940990] nscd[872]: 872 monitoring directory `/etc` (2)
vm-test-run-nginx-http3> server # [   11.958820] systemd-logind[633]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
vm-test-run-nginx-http3> server # [   11.964949] systemd-logind[633]: Watching system buttons on /dev/input/event2 (Power Button)
vm-test-run-nginx-http3> server # [   12.020434] systemd-logind[633]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
vm-test-run-nginx-http3> server # [   12.206312] intel_pmc_core intel_pmc_core.0:  initialized
vm-test-run-nginx-http3> server # [   12.105706] acme-site.local-start[886]: + set -euo pipefail
vm-test-run-nginx-http3> server # [   12.111981] acme-site.local-start[888]: + mkdir -p /var/lib/acme/acme-challenge/.well-known/acme-challenge
vm-test-run-nginx-http3> server # [   12.135976] acme-site.local-start[888]: + chgrp nginx /var/lib/acme/acme-challenge/.well-known/acme-challenge
vm-test-run-nginx-http3> server # [   12.153624] acme-site.local-start[886]: + echo 6a29a9c02a96942e7528
vm-test-run-nginx-http3> server # [   12.156209] acme-site.local-start[886]: + cmp -s domainhash.txt certificates/domainhash.txt
vm-test-run-nginx-http3> server # [   12.178934] acme-site.local-start[886]: + lego --accept-tos --path . -d site.local --email admin@site.local --key-type ec256 --http --http.webroot /var/lib/acme/acme-challenge --server https://ca.local:8443/acme/acme/directory run
vm-test-run-nginx-http3> ca # [   12.657263] step-ca[887]: badger 2022/05/01 19:43:59 INFO: All 0 tables opened in 0s
vm-test-run-nginx-http3> ca # [   12.828151] step-ca[887]: 2022/05/01 19:43:59 Serving HTTPS on 0.0.0.0:8443 ...
vm-test-run-nginx-http3> server # [   13.295642] acme-site.local-start[894]: 2022/05/01 19:44:00 No key found for account admin@site.local. Generating a P256 key.
vm-test-run-nginx-http3> server # [   13.301822] acme-site.local-start[894]: 2022/05/01 19:44:00 Saved key to accounts/ca.local_8443/admin@site.local/keys/admin@site.local.key
vm-test-run-nginx-http3> server # [   13.425297] acme-site.local-start[894]: 2022/05/01 19:44:00 Could not create client: get directory at 'https://ca.local:8443/acme/acme/directory': Get "https://ca.local:8443/acme/acme/directory": x509: certificate signed by unknown authority (possibly because of "x509: ECDSA verification failure" while trying to verify candidate authority certificate "Example Root CA")
vm-test-run-nginx-http3> ca # [   13.590314] step-ca[887]: 2022/05/01 19:44:00 net/http/server.go:3158: http: TLS handshake error from 192.168.2.102:38760: remote error: tls: bad certificate
vm-test-run-nginx-http3> server # [   13.434328] acme-site.local-start[886]: + echo Failed to fetch certificates. This may mean your DNS records are set up incorrectly. Selfsigned certs are in place and dependant services will still start.
vm-test-run-nginx-http3> server # [   13.442919] acme-site.local-start[886]: Failed to fetch certificates. This may mean your DNS records are set up incorrectly. Selfsigned certs are in place and dependant services will still start.
vm-test-run-nginx-http3> server # [   13.447621] acme-site.local-start[886]: + exit 10
vm-test-run-nginx-http3> server # [   13.450226] systemd[1]: acme-site.local.service: Main process exited, code=exited, status=10/n/a
vm-test-run-nginx-http3> server # [   13.453488] systemd[1]: acme-site.local.service: Failed with result 'exit-code'.
vm-test-run-nginx-http3> server # [   13.455929] systemd[1]: Failed to start Renew ACME certificate for site.local.
vm-test-run-nginx-http3> server # [   13.457954] systemd[1]: Dependency failed for acme-finished-site.local.target.
vm-test-run-nginx-http3> server # [   13.459863] systemd[1]: acme-finished-site.local.target: Job acme-finished-site.local.target/start failed with result 'dependency'.
vm-test-run-nginx-http3> server # [   13.462519] systemd[1]: acme-site.local.service: Consumed 330ms CPU time, received 1.6K IP traffic, sent 662B IP traffic.
vm-test-run-nginx-http3> server # [   13.465677] systemd[1]: Starting nginx-config-reload.service...
vm-test-run-nginx-http3> server # [   13.509514] systemd[1]: Reloading Nginx Web Server...
vm-test-run-nginx-http3> ca # Connection to localhost (::1) 8443 port [tcp/pcsync-https] succeeded!
vm-test-run-nginx-http3> ca # [   13.737711] step-ca[887]: 2022/05/01 19:44:00 net/http/server.go:3158: http: TLS handshake error from [::1]:60282: EOF
vm-test-run-nginx-http3> (finished: waiting for TCP port 8443, in 2.35 seconds)
vm-test-run-nginx-http3> server: waiting for unit acme-finished-site.local.target
vm-test-run-nginx-http3> server: waiting for the VM to finish booting
vm-test-run-nginx-http3> server: connected to guest root shell
vm-test-run-nginx-http3> server: (connecting took 0.00 seconds)
vm-test-run-nginx-http3> (finished: waiting for the VM to finish booting, in 0.00 seconds)
vm-test-run-nginx-http3> server # [   13.615636] nginx[922]: nginx: the configuration file /nix/store/hqgnf9cbsrxgs2m7541d3myhwhrgc5rc-nginx.conf syntax is ok
vm-test-run-nginx-http3> server # [   13.618723] nginx[922]: nginx: configuration file /nix/store/hqgnf9cbsrxgs2m7541d3myhwhrgc5rc-nginx.conf test is successful
vm-test-run-nginx-http3> server # [   13.701965] systemd[1]: Reloaded Nginx Web Server.
vm-test-run-nginx-http3> server # [   13.712593] systemd[1]: nginx-config-reload.service: Deactivated successfully.
vm-test-run-nginx-http3> server # [   13.718097] systemd[1]: Finished nginx-config-reload.service.
vm-test-run-nginx-http3> server # [   13.720391] systemd[1]: Reached target Multi-User System.
vm-test-run-nginx-http3> server # [   13.726759] systemd[1]: Startup finished in 4.508s (kernel) + 9.208s (userspace) = 13.717s.
vm-test-run-nginx-http3> cleanup
vm-test-run-nginx-http3> kill machine (pid 8)
vm-test-run-nginx-http3> ca # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12/bin/python3.9)
vm-test-run-nginx-http3> kill machine (pid 19)
vm-test-run-nginx-http3> client # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12/bin/python3.9)
vm-test-run-nginx-http3> kill machine (pid 30)
vm-test-run-nginx-http3> server # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/hym1n0ygqp9wcm7pxn4sfrql3fg7xa09-python3-3.9.12/bin/python3.9)
vm-test-run-nginx-http3> (finished: cleanup, in 0.09 seconds)
vm-test-run-nginx-http3> Traceback (most recent call last):
vm-test-run-nginx-http3>   File "/nix/store/349x5n5vx3s4xa4372jhnyi7aicsnjjm-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
vm-test-run-nginx-http3>     sys.exit(main())
vm-test-run-nginx-http3>   File "/nix/store/349x5n5vx3s4xa4372jhnyi7aicsnjjm-nixos-test-driver-1.1/lib/python3.9/site-packages/test_driver/__init__.py", line 114, in main
vm-test-run-nginx-http3>     driver.run_tests()
vm-test-run-nginx-http3>   File "/nix/store/349x5n5vx3s4xa4372jhnyi7aicsnjjm-nixos-test-driver-1.1/lib/python3.9/site-packages/test_driver/driver.py", line 146, in run_tests
vm-test-run-nginx-http3>     self.test_script()
vm-test-run-nginx-http3>   File "/nix/store/349x5n5vx3s4xa4372jhnyi7aicsnjjm-nixos-test-driver-1.1/lib/python3.9/site-packages/test_driver/driver.py", line 142, in test_script
vm-test-run-nginx-http3>     exec(self.tests, symbols, None)
vm-test-run-nginx-http3>   File "<string>", line 6, in <module>
vm-test-run-nginx-http3>   File "/nix/store/349x5n5vx3s4xa4372jhnyi7aicsnjjm-nixos-test-driver-1.1/lib/python3.9/site-packages/test_driver/machine.py", line 459, in wait_for_unit
vm-test-run-nginx-http3>     retry(check_active)
vm-test-run-nginx-http3>   File "/nix/store/349x5n5vx3s4xa4372jhnyi7aicsnjjm-nixos-test-driver-1.1/lib/python3.9/site-packages/test_driver/machine.py", line 126, in retry
vm-test-run-nginx-http3>     if fn(False):
vm-test-run-nginx-http3>   File "/nix/store/349x5n5vx3s4xa4372jhnyi7aicsnjjm-nixos-test-driver-1.1/lib/python3.9/site-packages/test_driver/machine.py", line 446, in check_active
vm-test-run-nginx-http3>     raise Exception(
vm-test-run-nginx-http3> Exception: unit "acme-finished-site.local.target" is inactive and there are no pending jobs
vm-test-run-nginx-http3> kill vlan (pid 7)
```
