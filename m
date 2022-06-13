From: "gerhard" <gerhard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: cloud connection issues
Date: Mon, 13 Jun 2022 09:10:45 +0000
Message-ID: <127375.c1153671004@nixpkgs.nixlore.dev>
In-Reply-To: <127375@nixpkgs.nixlore.dev>
References: <127375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127375#issuecomment-1153671004
X-GitHub-Login: gerhard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @wmertens!

This felt wrong, but it did the job:

```console
systemctl status netdata
● netdata.service - Real time performance monitoring
     Loaded: loaded (/etc/systemd/system/netdata.service; enabled; vendor preset: enabled)
     Active: active (running) since Sun 2022-06-12 10:19:12 BST; 23h ago
   Main PID: 16766 (netdata)
         IP: 12.9G in, 110.8M out
         IO: 92.0K read, 448.4M written
      Tasks: 65 (limit: 77049)
     Memory: 210.2M
        CPU: 1h 12min 6.171s
     CGroup: /system.slice/netdata.service
             ├─16766 /nix/store/fmfk43ngn4bwjzzdl7zw8lcbjd7b7b9w-netdata-1.34.1/bin/netdata -P /run/netdata/netdata.pid -D -c /etc/netdata/netdata.conf
             ├─16772 /nix/store/fmfk43ngn4bwjzzdl7zw8lcbjd7b7b9w-netdata-1.34.1/bin/netdata --special-spawn-server
             ├─16825 /nix/store/fmfk43ngn4bwjzzdl7zw8lcbjd7b7b9w-netdata-1.34.1/libexec/netdata/plugins.d/go.d.plugin 1
             ├─16826 /nix/store/w2g0a9qxxhvajnbgblngi1cg3a6xdp5g-wrapped-plugins/libexec/netdata/plugins.d/apps.plugin 1
             └─65410 /nix/store/fmfk43ngn4bwjzzdl7zw8lcbjd7b7b9w-netdata-1.34.1/libexec/netdata/plugins.d/nfacct.plugin 1

Jun 12 10:19:12 x22 systemd[1]: Started Real time performance monitoring.
Jun 12 10:19:12 x22 netdata[16766]: Found 0 legacy dbengines, setting multidb diskspace to 256MB
Jun 12 10:19:12 x22 netdata[16766]: Created file '/var/lib/netdata/dbengine_multihost_size' to store the computed value
Jun 12 10:19:12 x22 netdata[16766]: 2022-06-12 10:19:12: netdata INFO  : MAIN : Found 0 legacy dbengines, setting multidb diskspace to 256MB
Jun 12 10:19:12 x22 netdata[16766]: 2022-06-12 10:19:12: netdata INFO  : MAIN : Created file '/var/lib/netdata/dbengine_multihost_size' to store the computed value

PATH=nix/store/fmfk43ngn4bwjzzdl7zw8lcbjd7b7b9w-netdata-1.34.1/bin/:$PATH netdata-claim.sh -url=https://app.netdata.cloud -token=xxx
Token: ****************
Base URL: https://app.netdata.cloud
Id: b90c1792-ea30-11ec-99a0-7c10c9bf175c
Rooms:
Hostname: x22
Proxy:
Netdata user: netdata
Generating private/public key for the first time.
Generating RSA private key, 2048 bit long modulus (2 primes)
...................................+++++
............+++++
e is 65537 (0x010001)
Extracting public key from private key.
writing RSA key
Connection attempt 1 successful
Node was successfully claimed.
```

I will use your example above to do it properly and add a oneshot systemd service.
