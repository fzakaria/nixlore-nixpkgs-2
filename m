From: "alsoijw" <alsoijw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AMD random video crash
Date: Mon, 23 Aug 2021 14:55:53 +0000
Message-ID: <126771.c903848385@nixpkgs.nixlore.dev>
In-Reply-To: <126771@nixpkgs.nixlore.dev>
References: <126771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126771#issuecomment-903848385
X-GitHub-Login: alsoijw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem still exists, but firstly, it is more difficult to reproduce, and secondly, it does not lead to the sway crash but only to freeze for a few seconds and stop decoding the video in firefox instead, a green screen is displayed.

```
авг 23 11:58:49 nixos kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring gfx timeout, but soft recovered
авг 23 11:58:49 nixos kernel: [drm:amdgpu_dm_atomic_commit_tail [amdgpu]] *ERROR* Waiting for fences timed out!
авг 23 11:58:49 nixos kernel: [drm:amdgpu_dm_atomic_commit_tail [amdgpu]] *ERROR* Waiting for fences timed out!
авг 23 11:58:49 nixos pulseaudio[383585]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
авг 23 11:58:48 nixos pulseaudio[383585]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
авг 23 11:58:44 nixos kernel: [drm:amdgpu_dm_atomic_commit_tail [amdgpu]] *ERROR* Waiting for fences timed out!
авг 23 11:58:43 nixos pulseaudio[383585]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
авг 23 11:58:43 nixos pulseaudio[383585]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
авг 23 11:58:39 nixos kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring gfx timeout, but soft recovered
авг 23 11:58:39 nixos kernel: [drm:amdgpu_dm_atomic_commit_tail [amdgpu]] *ERROR* Waiting for fences timed out!
авг 23 11:58:38 nixos pulseaudio[383585]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
авг 23 11:58:38 nixos pulseaudio[383585]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
авг 23 11:58:33 nixos pulseaudio[383585]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
авг 23 11:58:33 nixos pulseaudio[383585]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
авг 23 11:58:29 nixos kernel: [drm:amdgpu_job_timedout [amdgpu]] *ERROR* ring gfx timeout, but soft recovered
авг 23 11:58:29 nixos kernel: [drm:amdgpu_dm_atomic_commit_tail [amdgpu]] *ERROR* Waiting for fences timed out!
авг 23 11:58:29 nixos kernel: [drm:amdgpu_dm_atomic_commit_tail [amdgpu]] *ERROR* Waiting for fences timed out!
авг 23 11:58:28 nixos pulseaudio[383585]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
авг 23 11:58:28 nixos pulseaudio[383585]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
авг 23 11:58:23 nixos pulseaudio[383585]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
авг 23 11:58:23 nixos pulseaudio[383585]: W: [pulseaudio] protocol-native.c: Denied access to client with invalid authentication data.
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00601031
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x0000800103603000 from IH client 0x1b (UTCL2)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:6 pasid:32794, for process Xwayland pid 747360 thread Xwayland:cs0 pid 747376)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00601031
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x0000800103612000 from IH client 0x1b (UTCL2)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:6 pasid:32794, for process Xwayland pid 747360 thread Xwayland:cs0 pid 747376)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00601031
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x0000800103618000 from IH client 0x1b (UTCL2)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:6 pasid:32794, for process Xwayland pid 747360 thread Xwayland:cs0 pid 747376)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00601031
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x0000800103609000 from IH client 0x1b (UTCL2)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:6 pasid:32794, for process Xwayland pid 747360 thread Xwayland:cs0 pid 747376)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00601031
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x0000800103616000 from IH client 0x1b (UTCL2)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:6 pasid:32794, for process Xwayland pid 747360 thread Xwayland:cs0 pid 747376)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00601031
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x0000800103607000 from IH client 0x1b (UTCL2)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:6 pasid:32794, for process Xwayland pid 747360 thread Xwayland:cs0 pid 747376)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00601031
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x0000800103601000 from IH client 0x1b (UTCL2)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:6 pasid:32794, for process Xwayland pid 747360 thread Xwayland:cs0 pid 747376)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00601031
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x0000800103610000 from IH client 0x1b (UTCL2)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:6 pasid:32794, for process Xwayland pid 747360 thread Xwayland:cs0 pid 747376)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00601031
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x0000800103600000 from IH client 0x1b (UTCL2)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:6 pasid:32794, for process Xwayland pid 747360 thread Xwayland:cs0 pid 747376)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          RW: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MAPPING_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          PERMISSION_FAULTS: 0x3
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          WALKER_ERROR: 0x0
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          MORE_FAULTS: 0x1
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:          Faulty UTCL2 client ID: TCP (0x8)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: VM_L2_PROTECTION_FAULT_STATUS:0x00601031
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu:   in page starting at address 0x000080010360f000 from IH client 0x1b (UTCL2)
авг 23 11:58:18 nixos kernel: amdgpu 0000:04:00.0: amdgpu: [gfxhub0] retry page fault (src_id:0 ring:0 vmid:6 pasid:32794, for process Xwayland pid 747360 thread Xwayland:cs0 pid 747376)
```
