From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Tue, 18 Jan 2022 19:20:11 +0000
Message-ID: <152626.c1015744886@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1015744886
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this breaks the integration test :(
```
node1 # [  313.323987] systemd[1]: cockroachdb.service: start-pre operation timed out. Terminating.
node1 # [  313.337251] systemd[1]: cockroachdb.service: Control process exited, code=killed, status=15/TERM
node1 # [  313.344168] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.353165] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.359737] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.362835] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.364356] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.365969] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.367521] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.368882] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.370666] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.372152] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.373558] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.374858] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.376229] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.377505] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.379085] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.380397] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.381971] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.383461] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.384888] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.386272] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.387548] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.389135] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.390735] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.392142] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.393355] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.394633] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.395888] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.397162] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.398409] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.399758] cockroachdb-pre-start[852]: 506 Cannot talk to daemon
node1 # [  313.401239] systemd[1]: cockroachdb.service: Failed with result 'timeout'.
node1 # [  313.402810] systemd[1]: Failed to start CockroachDB Server.
node1 # [  313.404202] systemd[1]: cockroachdb.service: Consumed 39ms CPU time, no IO, received 0B IP traffic, sent 852B IP traffic.
node1 # [  313.406727] systemd[1]: Reached target Multi-User System.
node1 # [  313.407957] systemd[1]: Startup finished in 6.683s (kernel) + 5min 6.678s (userspace) = 5min 13.362s.
node1 # [  323.385640] systemd[1]: cockroachdb.service: Scheduled restart job, restart counter is at 1.
node1 # [  323.391351] systemd[1]: Stopped CockroachDB Server.
node1 # [  323.393529] systemd[1]: cockroachdb.service: Consumed 39ms CPU time, no IO, received 0B IP traffic, sent 852B IP traffic.
node1 # [  323.399894] systemd[1]: Starting CockroachDB Server...
node1 # [  623.441617] systemd[1]: cockroachdb.service: start-pre operation timed out. Terminating.
node1 # [  623.468289] systemd[1]: cockroachdb.service: Control process exited, code=killed, status=15/TERM
node1 # [  623.471552] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.473355] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.475179] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.476786] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.478417] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.480156] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.481804] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.483639] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.485336] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.487302] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.488960] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.490561] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.492558] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.494468] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.496156] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.497688] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.499240] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.500827] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.502505] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.504464] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.506236] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.507785] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.509354] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.510968] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.512872] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.514423] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.516229] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.517897] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.519519] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.521440] cockroachdb-pre-start[2244]: 506 Cannot talk to daemon
node1 # [  623.523180] systemd[1]: cockroachdb.service: Failed with result 'timeout'.
node1 # [  623.525167] systemd[1]: Failed to start CockroachDB Server.
node1 # [  623.526692] systemd[1]: cockroachdb.service: Consumed 19ms CPU time, no IO, received 0B IP traffic, sent 852B IP traffic.
node1 # [  633.695870] systemd[1]: cockroachdb.service: Scheduled restart job, restart counter is at 2.
node1 # [  633.719973] systemd[1]: Stopped CockroachDB Server.
node1 # [  633.743877] systemd[1]: cockroachdb.service: Consumed 19ms CPU time, no IO, received 0B IP traffic, sent 852B IP traffic.
node1 # [  633.783954] systemd[1]: Starting CockroachDB Server...
node1 # [  689.135607] hrtimer: interrupt took 2179048 ns
node1 # [  900.077461] systemd[1]: Starting Cleanup of Temporary Directories...
node1 # [  900.146800] systemd[1]: systemd-tmpfiles-clean.service: Deactivated successfully.
node1 # [  900.150009] systemd[1]: Finished Cleanup of Temporary Directories.
node1 # [  933.942495] systemd[1]: cockroachdb.service: start-pre operation timed out. Terminating.
node1 # [  933.979556] systemd[1]: cockroachdb.service: Control process exited, code=killed, status=15/TERM
node1 # [  933.985409] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  933.990316] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  933.994786] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  933.998482] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.002713] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.006825] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.010920] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.014427] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.017899] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.021294] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.025589] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.029888] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.034240] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.038180] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.040919] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.043526] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.045901] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.048314] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.050900] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.053460] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.055926] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.057982] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.060164] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.062258] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.064343] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.066225] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.067966] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.069713] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.071451] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.073230] cockroachdb-pre-start[3579]: 506 Cannot talk to daemon
node1 # [  934.075150] systemd[1]: cockroachdb.service: Failed with result 'timeout'.
node1 # [  934.077284] systemd[1]: Failed to start CockroachDB Server.
```
