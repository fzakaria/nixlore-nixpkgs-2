From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Sat, 10 Feb 2024 19:48:20 +0000
Message-ID: <260745.c1937105769@nixpkgs.nixlore.dev>
In-Reply-To: <260745@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#issuecomment-1937105769
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build successfully with Ryzen 7840U, 64G RAM, 128G SWAP
```
$ NIXPKGS_ALLOW_UNFREE=1 /usr/bin/env time -v -p nix build --expr \
'with import <nixpkgs> {};
pkgs.onnxruntime.override {cudaSupport=true;}' -I nixpkgs=flake:github:autrimpo/nixpkgs/onnxruntime-gpu --impure -L

	User time (seconds): 8.63
	System time (seconds): 3.53
	Percent of CPU this job got: 0%
	Elapsed (wall clock) time (h:mm:ss or m:ss): 1:39:04
	Average shared text size (kbytes): 0
	Average unshared data size (kbytes): 0
	Average stack size (kbytes): 0
	Average total size (kbytes): 0
	Maximum resident set size (kbytes): 202484
	Average resident set size (kbytes): 0
	Major (requiring I/O) page faults: 9091
	Minor (reclaiming a frame) page faults: 54275
	Voluntary context switches: 245455
	Involuntary context switches: 16843
	Swaps: 0
	File system inputs: 138184
	File system outputs: 152
	Socket messages sent: 0
	Socket messages received: 0
	Signals delivered: 0
	Page size (bytes): 4096
	Exit status: 0
```
