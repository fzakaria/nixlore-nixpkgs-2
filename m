From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git immediately dies on aarch64-darwin
Date: Wed, 05 Nov 2025 22:29:10 +0000
Message-ID: <208951.c3493856513@nixpkgs.nixlore.dev>
In-Reply-To: <208951@nixpkgs.nixlore.dev>
References: <208951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208951#issuecomment-3493856513
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt Yes, this was with a local rebuild. Here is a log that might help. Running just that specific `ld` that also fails `codesign --verify --verbose`

> 2025-11-05 22:17:47.986999+0000 0x3753f0   Default     0x0                  0      0    kernel: ignoring detached code signature on 'ld' with cdhash 'cdb8c23f57d9b9d613d68d272b3dee377d6338f1' because it is invalid, or not a simple adhoc signature.
2025-11-05 22:17:47.987246+0000 0x3753f1   Default     0x0                  0      0    kernel: CODE SIGNING: process 70867[ld]: rejecting invalid page at address 0x10237c000 from offset 0x0 in file "/nix/store/7898s9fb855c5v4wqm20bndy2a6pa519-ld64-954.16/bin/ld" (cs_mtime:1.0 == mtime:1.0) (signed:1 validated:1 tainted:1 nx:0 wpmapped:0 dirty:0 depth:0)
2025-11-05 22:17:47.987345+0000 0x3753f1   Default     0x0                  0      0    kernel: ld[70867] Corpse allowed 1 of 5
2025-11-05 22:17:47.989331+0000 0x36f284   Default     0x0                  0      0    kernel: CODE SIGNING: process 69951[ReportCrash]: rejecting invalid page at address 0xd3a800000 from offset 0x0 in file "<nil>" (cs_mtime:0.0 == mtime:0.0) (signed:0 validated:0 tainted:1 nx:0 wpmapped:0 dirty:1 depth:0)
2025-11-05 22:17:47.989400+0000 0x36f284   Default     0x0                  0      0    kernel: ReportCrash[69951] Corpse allowed 2 of 5
2025-11-05 22:17:47.989473+0000 0x3753f1   Default     0x0                  0      0    kernel: Failed to send exception EXC_CORPSE_NOTIFY. error code: -308 for pid 70867
2025-11-05 22:17:47.989588+0000 0x36f284   Default     0x0                  0      0    kernel: Corpse released, count at 1
