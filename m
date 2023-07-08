From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf3d: init at 1.0.0
Date: Sat, 08 Jul 2023 12:25:04 +0000
Message-ID: <241947.r1520699752@nixpkgs.nixlore.dev>
In-Reply-To: <241947@nixpkgs.nixlore.dev>
References: <241947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241947#pullrequestreview-1520699752
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good to me overall, is building and usable when adding `iperf3` to path:

```
[clerie@krypton pr-241947]$ iperf3d --server
Listening on: [::]:6201
Dynamic port range: 7000-7999
thread 'tokio-runtime-worker' panicked at 'Failed to spawn iperf3 server: Os { code: 2, kind: NotFound, message: "No such file or directory" }', src/server.rs:287:14
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
^C
[clerie@krypton pr-241947]$ nix shell nixpkgs#iperf3
[clerie@krypton pr-241947]$ iperf3d --server
Listening on: [::]:6201
Dynamic port range: 7000-7999
-----------------------------------------------------------
Server listening on 7000 (test #1)
-----------------------------------------------------------
Accepted connection from ::1, port 50494
[  5] local ::1 port 7000 connected to ::1 port 50504
[ ID] Interval           Transfer     Bitrate
[  5]   0.00-1.00   sec  4.70 GBytes  40.4 Gbits/sec                  
[  5]   1.00-2.00   sec  4.76 GBytes  40.9 Gbits/sec                  
[  5]   2.00-3.00   sec  4.91 GBytes  42.1 Gbits/sec                  
[  5]   3.00-4.00   sec  4.60 GBytes  39.5 Gbits/sec                  
[  5]   4.00-5.00   sec  4.73 GBytes  40.7 Gbits/sec                  
[  5]   5.00-6.00   sec  4.65 GBytes  39.9 Gbits/sec                  
[  5]   6.00-7.00   sec  4.59 GBytes  39.4 Gbits/sec                  
[  5]   7.00-8.00   sec  4.33 GBytes  37.2 Gbits/sec                  
[  5]   8.00-9.00   sec  4.35 GBytes  37.4 Gbits/sec                  
[  5]   9.00-10.00  sec  4.70 GBytes  40.4 Gbits/sec                  
[  5]  10.00-10.00  sec  4.19 MBytes  42.2 Gbits/sec                  
- - - - - - - - - - - - - - - - - - - - - - - - -
[ ID] Interval           Transfer     Bitrate
[  5]   0.00-10.00  sec  46.3 GBytes  39.8 Gbits/sec                  receiver
^C
[clerie@krypton pr-241947]$ 
```
