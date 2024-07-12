From: "qlexqndru" <qlexqndru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: builder for '/nix/store/pbwah23n5vhb64bpdb39hb3hpv6v325f-fprintd-tod-1.90.9.drv' failed with exit code 1
Date: Fri, 12 Jul 2024 09:55:07 +0000
Message-ID: <175212.c2225231099@nixpkgs.nixlore.dev>
In-Reply-To: <175212@nixpkgs.nixlore.dev>
References: <175212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175212#issuecomment-2225231099
X-GitHub-Login: qlexqndru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have been trying to make this work with: libfprint-2-tod1-goodix-550a

It is building correctly, no errors, but on enrolling:

~ ❯ sudo fprintd-enroll                                                                                            ⏎
[sudo] password for qlexqndru:
Using device /net/reactivated/Fprint/Device/0
Enrolling right-index-finger finger.
Enroll result: enroll-unknown-error

I am using the latest 1.94.7

Anyone else in my shoes? Or any ideas?

Any help is appreciated, thank you!

journalctl

> Jul 12 13:02:38 0xQ fprintd[23895]: Using cross-namespace EXTERNAL authentication (this will deadlock if server is GDBus < 2.73.3)
Jul 12 13:02:38 0xQ fprintd[23895]: About to load configuration file '/nix/store/fwqf97ljyiv2pq6c0ibfchmilbmfzqi7-fprintd-1.94.3/etc/fprintd.conf'
Jul 12 13:02:38 0xQ fprintd[23895]: Launching FprintObject
Jul 12 13:02:38 0xQ fprintd[23895]: Opening driver /nix/store/clmh3fz32d296pvgcjjkbsmk0njnlqva-libfprint-2-tod1-goodix-550a-0.0.9/lib/libfprint-2/tod-1/libfprint-tod-goodix-550a-0.0.9.so
Jul 12 13:02:38 0xQ fprintd[23895]: Found TOD entry point symbol 0x7f580205a630, GType is 927808096
Jul 12 13:02:38 0xQ fprintd[23895]: Loading driver goodix-tod (Goodix Fingerprint Sensor 550A)
Jul 12 13:02:38 0xQ fprintd[23895]: Initializing features for driver goodix-tod
Jul 12 13:02:38 0xQ fprintd[23895]: Preparing devices for resume
Jul 12 13:02:38 0xQ fprintd[23895]: No driver found for USB device 1D6B:0003
Jul 12 13:02:38 0xQ fprintd[23895]: No driver found for USB device 5986:215D
Jul 12 13:02:38 0xQ fprintd[23895]: No driver found for USB device 8087:0026
Jul 12 13:02:38 0xQ fprintd[23895]: No driver found for USB device 1D6B:0002
Jul 12 13:02:38 0xQ fprintd[23895]: No driver found for USB device 1D6B:0003
Jul 12 13:02:38 0xQ fprintd[23895]: No driver found for USB device 1D6B:0002
Jul 12 13:02:38 0xQ fprintd[23895]: GFUSB_GM168SEC_APP_15045
Jul 12 13:02:39 0xQ fprintd[23895]: Device reported probe completion
Jul 12 13:02:39 0xQ fprintd[23895]: Got delay inhibitor for sleep.
Jul 12 13:02:39 0xQ fprintd[23895]: Completing action FPI_DEVICE_ACTION_PROBE in idle!
Jul 12 13:02:39 0xQ fprintd[23895]: Updated temperature model after 0.65 seconds, ratio 0.27 -> 0.27, active 0 -> 0, FP_TEMPERATURE_COLD -> FP_TEMPERATURE_COLD
Jul 12 13:02:39 0xQ fprintd[23895]: Device Goodix Fingerprint Sensor 550A scan type changed to 'press'
Jul 12 13:02:39 0xQ fprintd[23895]: Device Goodix Fingerprint Sensor 550A enroll stages changed to 13
Jul 12 13:02:39 0xQ fprintd[23895]: Finger present 0
Jul 12 13:02:39 0xQ fprintd[23895]: Finger needed 0
Jul 12 13:02:39 0xQ fprintd[23895]: entering main loop
Jul 12 13:02:39 0xQ fprintd[23895]: D-Bus service launched with name: net.reactivated.Fprint
Jul 12 13:02:39 0xQ systemd[1]: Started Fingerprint Authentication Daemon.
Jul 12 13:02:46 0xQ fprintd[23895]: Requesting authorization from :1.183 to call method 'ListEnrolledFingers' for device 'Goodix Fingerprint Sensor 550A'
Jul 12 13:02:46 0xQ fprintd[23895]: Getting authorization to perform Polkit action net.reactivated.fprint.device.setusername
Jul 12 13:02:46 0xQ fprintd[23895]: Getting authorization to perform Polkit action net.reactivated.fprint.device.verify
Jul 12 13:02:46 0xQ fprintd[23895]: Authorization granted to :1.183 to call method 'ListEnrolledFingers' for device 'Goodix Fingerprint Sensor 550A'!
Jul 12 13:02:46 0xQ fprintd[23895]: file_storage_discover_prints() for user 'qlexqndru' in '/var/lib/fprint/qlexqndru/goodix-tod/0'
Jul 12 13:02:46 0xQ fprintd[23895]: scan_dev_storedir(): opendir("/var/lib/fprint/qlexqndru/goodix-tod/0") failed: Error opening directory “/var/lib/fprint/qlexqndru/goodix-tod/0”: No such>
Jul 12 13:02:50 0xQ fprintd[23895]: Requesting authorization from :1.184 to call method 'Claim' for device 'Goodix Fingerprint Sensor 550A'
Jul 12 13:02:50 0xQ fprintd[23895]: Getting authorization to perform Polkit action net.reactivated.fprint.device.verify
Jul 12 13:02:50 0xQ fprintd[23895]: Authorization granted to :1.184 to call method 'Claim' for device 'Goodix Fingerprint Sensor 550A'!
Jul 12 13:02:50 0xQ fprintd[23895]: user 'root' claiming the device: 0
Jul 12 13:02:50 0xQ fprintd[23895]: GFUSB_GM168SEC_APP_15045
Jul 12 13:02:50 0xQ fprintd[23895]: Device reported open completion
Jul 12 13:02:50 0xQ fprintd[23895]: Completing action FPI_DEVICE_ACTION_OPEN in idle!
Jul 12 13:02:50 0xQ fprintd[23895]: Updated temperature model after 11.51 seconds, ratio 0.27 -> 0.26, active 0 -> 0, FP_TEMPERATURE_COLD -> FP_TEMPERATURE_COLD
Jul 12 13:02:50 0xQ fprintd[23895]: claimed device 0
Jul 12 13:02:50 0xQ fprintd[23895]: Requesting authorization from :1.184 to call method 'EnrollStart' for device 'Goodix Fingerprint Sensor 550A'
Jul 12 13:02:50 0xQ fprintd[23895]: Getting authorization to perform Polkit action net.reactivated.fprint.device.enroll
Jul 12 13:02:50 0xQ fprintd[23895]: Authorization granted to :1.184 to call method 'EnrollStart' for device 'Goodix Fingerprint Sensor 550A'!
Jul 12 13:02:50 0xQ fprintd[23895]: file_storage_print_data_load(): loaded '/var/lib/fprint/root/goodix-tod/0/7' Unknown error -2
Jul 12 13:02:50 0xQ fprintd[23895]: start enrollment device 0 finger 7
Jul 12 13:02:50 0xQ fprintd[23895]: file_storage_discover_prints() for user 'goodix' in '/var/lib/fprint/goodix/goodix-tod/0'
Jul 12 13:02:50 0xQ fprintd[23895]: scan_dev_storedir(): opendir("/var/lib/fprint/goodix/goodix-tod/0") failed: Error opening directory “/var/lib/fprint/goodix/goodix-tod/0”: No such file >
Jul 12 13:02:50 0xQ fprintd[23895]: Updated temperature model after 0.00 seconds, ratio 0.26 -> 0.26, active 1 -> 1, FP_TEMPERATURE_COLD -> FP_TEMPERATURE_COLD
Jul 12 13:02:50 0xQ fprintd[23895]: [goodix-tod] IDENTIFY_START_NUM_STATES entering state 0
Jul 12 13:02:50 0xQ fprintd[23895]: [goodix-tod] IDENTIFY_START_NUM_STATES entering state 1
Jul 12 13:02:51 0xQ fprintd[23895]: Identify result: 0, index: -1
Jul 12 13:02:51 0xQ fprintd[23895]: [goodix-tod] SSM IDENTIFY_START_NUM_STATES failed in state 1 with error: An unspecified error occurred!
Jul 12 13:02:51 0xQ fprintd[23895]: [goodix-tod] IDENTIFY_START_NUM_STATES completed with error: An unspecified error occurred!
Jul 12 13:02:51 0xQ fprintd[23895]: Device reported identify completion
Jul 12 13:02:51 0xQ fprintd[23895]: Completing action FPI_DEVICE_ACTION_IDENTIFY in idle!
Jul 12 13:02:51 0xQ fprintd[23895]: Updated temperature model after 1.16 seconds, ratio 0.26 -> 0.27, active 0 -> 0, FP_TEMPERATURE_COLD -> FP_TEMPERATURE_COLD
Jul 12 13:02:51 0xQ fprintd[23895]: Device reported an error during identify for enroll: An unspecified error occurred!
Jul 12 13:02:51 0xQ fprintd[23895]: Requesting authorization from :1.184 to call method 'EnrollStop' for device 'Goodix Fingerprint Sensor 550A'
Jul 12 13:02:51 0xQ fprintd[23895]: Authorization granted to :1.184 to call method 'EnrollStop' for device 'Goodix Fingerprint Sensor 550A'!
Jul 12 13:02:51 0xQ fprintd[23895]: Requesting authorization from :1.184 to call method 'Release' for device 'Goodix Fingerprint Sensor 550A'
Jul 12 13:02:51 0xQ fprintd[23895]: Authorization granted to :1.184 to call method 'Release' for device 'Goodix Fingerprint Sensor 550A'!
Jul 12 13:02:52 0xQ fprintd[23895]: Device reported close completion
Jul 12 13:02:52 0xQ fprintd[23895]: Completing action FPI_DEVICE_ACTION_CLOSE in idle!
Jul 12 13:02:52 0xQ fprintd[23895]: Updated temperature model after 0.51 seconds, ratio 0.27 -> 0.27, active 0 -> 0, FP_TEMPERATURE_COLD -> FP_TEMPERATURE_COLD
Jul 12 13:02:52 0xQ fprintd[23895]: released device 0
