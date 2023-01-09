From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lima-bin: init binary derivation at 0.14.2
Date: Mon, 09 Jan 2023 15:31:00 +0000
Message-ID: <209171.c1375799967@nixpkgs.nixlore.dev>
In-Reply-To: <209171@nixpkgs.nixlore.dev>
References: <209171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209171#issuecomment-1375799967
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for an easier reproducer: `limactl start --name vz template://experimental/vz` should create a vz-based VM, and fail:

```
$ limactl start --name vz template://experimental/vz
? Creating an instance "vz" Proceed with the current configuration
INFO[0001] Attempting to download the image from "https://cloud-images.ubuntu.com/releases/22.04/release/ubuntu-22.04-server-cloudimg-arm64.img"  digest=
613.88 MiB / 613.88 MiB [----------------------------------] 100.00% 51.60 MiB/s
INFO[0013] Downloaded the image from "https://cloud-images.ubuntu.com/releases/22.04/release/ubuntu-22.04-server-cloudimg-arm64.img"
INFO[0016] Attempting to download the nerdctl archive from "https://github.com/containerd/nerdctl/releases/download/v1.1.0/nerdctl-full-1.1.0-linux-arm64.tar.gz"  digest="sha256:3b613a1be5a24460c44bb93a3609b790ada94e06efd1a86467d45bec7da8b449"
190.14 MiB / 190.14 MiB [----------------------------------] 100.00% 15.34 MiB/s
INFO[0029] Downloaded the nerdctl archive from "https://github.com/containerd/nerdctl/releases/download/v1.1.0/nerdctl-full-1.1.0-linux-arm64.tar.gz"
INFO[0030] [hostagent] Starting VZ (hint: to watch the boot progress, see "/Users/roblabla/.lima/vz/serial.log")
INFO[0030] [hostagent] Setting up Rosetta share
FATA[0031] exiting, status={Running:false Degraded:false Exiting:true Errors:[] SSHLocalPort:0} (hint: see "/Users/roblabla/.lima/vz/ha.stderr.log")
```

And here's the ha.stderr.log:

```
$ cat ~/.lima/vz/ha.stderr.log
{"level":"debug","msg":"Creating iso file /Users/roblabla/.lima/vz/cidata.iso","time":"2023-01-09T16:30:21+01:00"}
{"level":"debug","msg":"Using /var/folders/p7/cywn8zl53tn4_97kfys4lxc00000gn/T/diskfs_iso2028567672 as workspace","time":"2023-01-09T16:30:21+01:00"}
{"level":"debug","msg":"OpenSSH version 9.1.1 detected","time":"2023-01-09T16:30:21+01:00"}
{"level":"debug","msg":"AES accelerator seems available, prioritizing aes128-gcm@openssh.com and aes256-gcm@openssh.com","time":"2023-01-09T16:30:21+01:00"}
{"level":"info","msg":"Starting VZ (hint: to watch the boot progress, see \"/Users/roblabla/.lima/vz/serial.log\")","time":"2023-01-09T16:30:21+01:00"}
{"level":"debug","msg":"Start tcp server listening on: 127.0.0.1:49858","time":"2023-01-09T16:30:21+01:00"}
{"level":"debug","msg":"Start udp server listening on: 127.0.0.1:49693","time":"2023-01-09T16:30:21+01:00"}
{"level":"info","msg":"Setting up Rosetta share","time":"2023-01-09T16:30:21+01:00"}
{"level":"fatal","msg":"Error Domain=VZErrorDomain Code=2 Description=\"Invalid virtual machine configuration. The process doesn’t have the “com.apple.security.virtualization” entitlement.\" UserInfo={\n    NSLocalizedFailure = \"Invalid virtual machine configuration.\";\n    NSLocalizedFailureReason = \"The process doesn\\U2019t have the \\U201ccom.apple.security.virtualization\\U201d entitlement.\";\n}","time":"2023-01-09T16:30:21+01:00"}
```
