From: "boozedog" <boozedog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: builder for '/nix/store/pbwah23n5vhb64bpdb39hb3hpv6v325f-fprintd-tod-1.90.9.drv' failed with exit code 1
Date: Tue, 05 Jul 2022 14:20:36 +0000
Message-ID: <175212.c1175119104@nixpkgs.nixlore.dev>
In-Reply-To: <175212@nixpkgs.nixlore.dev>
References: <175212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175212#issuecomment-1175119104
X-GitHub-Login: boozedog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hmenke I was able to get it installed using your workaround!

But when I try to enroll, as soon as I touch the fingerprint sensor, I get `enroll-unknown-error`:
```
dude on xps-nixos in ~ $ sudo fprintd-enroll 
Using device /net/reactivated/Fprint/Device/0
Enrolling right-index-finger finger.
Enroll result: enroll-unknown-error
```
Here's `journalctl -u fprintd`:
```
Jul 05 10:12:22 xps-nixos fprintd[4357]: About to load configuration file '/nix/store/5n7l5i5r770kdvvcn2vy068n0klzb2xm-fprintd-1.94.2/etc/fprintd.conf'
Jul 05 10:12:22 xps-nixos fprintd[4357]: Launching FprintObject
Jul 05 10:12:22 xps-nixos fprintd[4357]: Opening driver /nix/store/rs5vphr1qdig7ijxxlz19ab6wnajclak-libfprint-2-tod1-goodix-0.0.6/lib/libfprint-2/tod-1/libfprint-tod->
Jul 05 10:12:22 xps-nixos fprintd[4357]: Found TOD entry point symbol 0x7fca549d9920, GType is 38144592
Jul 05 10:12:22 xps-nixos fprintd[4357]: Loading driver goodix-tod (Goodix Fingerprint Sensor 53xc)
Jul 05 10:12:22 xps-nixos fprintd[4357]: Initializing features for driver goodix-tod
Jul 05 10:12:22 xps-nixos fprintd[4357]: Preparing devices for resume
Jul 05 10:12:22 xps-nixos fprintd[4357]: No driver found for USB device 1D6B:0003
Jul 05 10:12:22 xps-nixos fprintd[4357]: No driver found for USB device 0C45:672A
Jul 05 10:12:22 xps-nixos fprintd[4357]: No driver found for USB device 8087:0026
Jul 05 10:12:22 xps-nixos fprintd[4357]: No driver found for USB device 1D6B:0002
Jul 05 10:12:22 xps-nixos fprintd[4357]: No driver found for USB device 1D6B:0003
Jul 05 10:12:22 xps-nixos fprintd[4357]: No driver found for USB device 1D6B:0002
Jul 05 10:12:22 xps-nixos fprintd[4357]: Goodix libfpfint-tod driver version 0.0.6
Jul 05 10:12:22 xps-nixos fprintd[4357]: Device reported probe completion
Jul 05 10:12:22 xps-nixos fprintd[4357]: Got delay inhibitor for sleep.
Jul 05 10:12:22 xps-nixos fprintd[4357]: Completing action FPI_DEVICE_ACTION_PROBE in idle!
Jul 05 10:12:22 xps-nixos fprintd[4357]: Updated temperature model after 0.81 seconds, ratio 0.27 -> 0.27, active 0 -> 0, FP_TEMPERATURE_COLD -> FP_TEMPERATURE_COLD
Jul 05 10:12:22 xps-nixos fprintd[4357]: Device Goodix Fingerprint Sensor 53xc scan type changed to 'press'
Jul 05 10:12:22 xps-nixos fprintd[4357]: Device Goodix Fingerprint Sensor 53xc enroll stages changed to 13
Jul 05 10:12:22 xps-nixos fprintd[4357]: Finger present 0
Jul 05 10:12:22 xps-nixos fprintd[4357]: Finger needed 0
Jul 05 10:12:22 xps-nixos fprintd[4357]: entering main loop
Jul 05 10:12:22 xps-nixos systemd[1]: Started Fingerprint Authentication Daemon.
Jul 05 10:12:22 xps-nixos fprintd[4357]: D-Bus service launched with name: net.reactivated.Fprint
Jul 05 10:12:22 xps-nixos fprintd[4357]: Requesting authorization from :1.108 to call method 'Claim' for device 'Goodix Fingerprint Sensor 53xc'
Jul 05 10:12:22 xps-nixos fprintd[4357]: Getting authorization to perform Polkit action net.reactivated.fprint.device.verify
Jul 05 10:12:22 xps-nixos fprintd[4357]: Authorization granted to :1.108 to call method 'Claim' for device 'Goodix Fingerprint Sensor 53xc'!
Jul 05 10:12:22 xps-nixos fprintd[4357]: user 'root' claiming the device: 0
Jul 05 10:12:22 xps-nixos fprintd[4357]: 684020696: ../fprint-tod-goodix.c:536
Jul 05 10:12:23 xps-nixos fprintd[4357]: Device reported open completion
Jul 05 10:12:23 xps-nixos fprintd[4357]: Completing action FPI_DEVICE_ACTION_OPEN in idle!
Jul 05 10:12:23 xps-nixos fprintd[4357]: Updated temperature model after 0.71 seconds, ratio 0.27 -> 0.27, active 0 -> 0, FP_TEMPERATURE_COLD -> FP_TEMPERATURE_COLD
Jul 05 10:12:23 xps-nixos fprintd[4357]: claimed device 0
Jul 05 10:12:23 xps-nixos fprintd[4357]: Requesting authorization from :1.108 to call method 'EnrollStart' for device 'Goodix Fingerprint Sensor 53xc'
Jul 05 10:12:23 xps-nixos fprintd[4357]: Getting authorization to perform Polkit action net.reactivated.fprint.device.enroll
Jul 05 10:12:23 xps-nixos fprintd[4357]: Authorization granted to :1.108 to call method 'EnrollStart' for device 'Goodix Fingerprint Sensor 53xc'!
Jul 05 10:12:23 xps-nixos fprintd[4357]: file_storage_print_data_load(): loaded '/var/lib/fprint/root/goodix-tod/0/7' Unknown error -2
Jul 05 10:12:23 xps-nixos fprintd[4357]: start enrollment device 0 finger 7
Jul 05 10:12:23 xps-nixos fprintd[4357]: file_storage_discover_prints() for user 'goodix' in '/var/lib/fprint/goodix/goodix-tod/0'
Jul 05 10:12:23 xps-nixos fprintd[4357]: scan_dev_storedir(): opendir("/var/lib/fprint/goodix/goodix-tod/0") failed: Error opening directory “/var/lib/fprint/goodix/g>
Jul 05 10:12:23 xps-nixos fprintd[4357]: Failed to clear storage before first enrollment: Device has no storage.
Jul 05 10:12:23 xps-nixos fprintd[4357]: file_storage_discover_prints() for user 'goodix' in '/var/lib/fprint/goodix/goodix-tod/0'
Jul 05 10:12:23 xps-nixos fprintd[4357]: scan_dev_storedir(): opendir("/var/lib/fprint/goodix/goodix-tod/0") failed: Error opening directory “/var/lib/fprint/goodix/g>
Jul 05 10:12:23 xps-nixos fprintd[4357]: Updated temperature model after 0.00 seconds, ratio 0.27 -> 0.27, active 1 -> 1, FP_TEMPERATURE_COLD -> FP_TEMPERATURE_COLD
Jul 05 10:12:23 xps-nixos fprintd[4357]: 684720893: ../fprint-tod-goodix.c:800
Jul 05 10:12:23 xps-nixos fprintd[4357]: [goodix-tod] IDENTIFY_START_NUM_STATES entering state 0
Jul 05 10:12:23 xps-nixos fprintd[4357]: [goodix-tod] IDENTIFY_START_NUM_STATES entering state 1
Jul 05 10:12:23 xps-nixos fprintd[4357]: Updated temperature model after 0.29 seconds, ratio 0.27 -> 0.27, active 1 -> 1, FP_TEMPERATURE_COLD -> FP_TEMPERATURE_WARM
Jul 05 10:12:25 xps-nixos fprintd[4357]: Identify result: 0, index: -1
Jul 05 10:12:25 xps-nixos fprintd[4357]: [goodix-tod] SSM IDENTIFY_START_NUM_STATES failed in state 1 with error: An unspecified error occurred!
Jul 05 10:12:25 xps-nixos fprintd[4357]: [goodix-tod] IDENTIFY_START_NUM_STATES completed with error: An unspecified error occurred!
Jul 05 10:12:25 xps-nixos fprintd[4357]: Identify complete!
Jul 05 10:12:25 xps-nixos fprintd[4357]: Device reported identify completion
Jul 05 10:12:25 xps-nixos fprintd[4357]: Completing action FPI_DEVICE_ACTION_IDENTIFY in idle!
Jul 05 10:12:25 xps-nixos fprintd[4357]: Updated temperature model after 1.23 seconds, ratio 0.27 -> 0.27, active 0 -> 0, FP_TEMPERATURE_WARM -> FP_TEMPERATURE_WARM
Jul 05 10:12:25 xps-nixos fprintd[4357]: Device reported an error during identify for enroll: An unspecified error occurred!
Jul 05 10:12:25 xps-nixos fprintd[4357]: Requesting authorization from :1.108 to call method 'EnrollStop' for device 'Goodix Fingerprint Sensor 53xc'
Jul 05 10:12:25 xps-nixos fprintd[4357]: Authorization granted to :1.108 to call method 'EnrollStop' for device 'Goodix Fingerprint Sensor 53xc'!
Jul 05 10:12:25 xps-nixos fprintd[4357]: Requesting authorization from :1.108 to call method 'Release' for device 'Goodix Fingerprint Sensor 53xc'
Jul 05 10:12:25 xps-nixos fprintd[4357]: Authorization granted to :1.108 to call method 'Release' for device 'Goodix Fingerprint Sensor 53xc'!
Jul 05 10:12:25 xps-nixos fprintd[4357]: 686240943: ../fprint-tod-goodix.c:578
Jul 05 10:12:25 xps-nixos fprintd[4357]: Device reported close completion
Jul 05 10:12:25 xps-nixos fprintd[4357]: Completing action FPI_DEVICE_ACTION_CLOSE in idle!
Jul 05 10:12:25 xps-nixos fprintd[4357]: Updated temperature model after 0.51 seconds, ratio 0.27 -> 0.27, active 0 -> 0, FP_TEMPERATURE_WARM -> FP_TEMPERATURE_WARM
Jul 05 10:12:25 xps-nixos fprintd[4357]: released device 0
```
```
