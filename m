From: "s-ol" <s-ol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Sun, 26 Dec 2021 13:59:00 +0000
Message-ID: <94032.c1001187384@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-1001187384
X-GitHub-Login: s-ol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @davidak for the PR, that made it quite easy to test. It builds and launches fine, but once the loading popup reaches "ready" it glitched out the GPU somehow, here's dmesg from when it started:


```
[97980.234821] process 'store/2akb5vgiiacsincfq2k43y0m6i398vl4-davinci-resolve-17.4.1/bin/resolve' started with execu
table stack
[98007.406956] amdgpu: qcm fence wait loop timeout expired
[98007.406962] amdgpu: The cp might be in an unrecoverable state due to an unsuccessful queues preemption
[98007.406964] amdgpu: Failed to evict process queues
[98007.406965] amdgpu: Failed to quiesce KFD
[98007.406973] amdgpu 0000:07:00.0: amdgpu: GPU reset begin!
[98007.490827] [drm] free PSP TMR buffer
[98007.519035] amdgpu 0000:07:00.0: amdgpu: MODE2 reset
[98007.519108] amdgpu 0000:07:00.0: amdgpu: GPU reset succeeded, trying to resume
[98007.519238] [drm] PCIE GART of 1024M enabled.
[98007.519241] [drm] PTB located at 0x000000F400900000
[98007.519257] [drm] VRAM is lost due to GPU reset!
[98007.519480] [drm] PSP is resuming...
[98007.539524] [drm] reserve 0x400000 from 0xf41f800000 for PSP TMR
[98007.625826] amdgpu 0000:07:00.0: amdgpu: RAS: optional ras ta ucode is not available
[98007.634852] amdgpu 0000:07:00.0: amdgpu: RAP: optional rap ta ucode is not available
[98007.634858] amdgpu 0000:07:00.0: amdgpu: SECUREDISPLAY: securedisplay ta ucode is not available
[98007.634862] amdgpu 0000:07:00.0: amdgpu: SMU is resuming...
[98007.635289] amdgpu 0000:07:00.0: amdgpu: SMU is resumed successfully!
[98007.841210] [drm] kiq ring mec 2 pipe 1 q 0
[98007.841867] [drm] DMUB hardware initialized: version=0x01010019
[98008.087137] [drm] VCN decode and encode initialized successfully(under DPG Mode).
[98008.087193] [drm] JPEG decode initialized successfully.
[98008.087198] amdgpu 0000:07:00.0: amdgpu: ring gfx uses VM inv eng 0 on hub 0
[98008.087200] amdgpu 0000:07:00.0: amdgpu: ring comp_1.0.0 uses VM inv eng 1 on hub 0
[98008.087201] amdgpu 0000:07:00.0: amdgpu: ring comp_1.1.0 uses VM inv eng 4 on hub 0
[98008.087202] amdgpu 0000:07:00.0: amdgpu: ring comp_1.2.0 uses VM inv eng 5 on hub 0
[98008.087203] amdgpu 0000:07:00.0: amdgpu: ring comp_1.3.0 uses VM inv eng 6 on hub 0
[98008.087204] amdgpu 0000:07:00.0: amdgpu: ring comp_1.0.1 uses VM inv eng 7 on hub 0
[98008.087205] amdgpu 0000:07:00.0: amdgpu: ring comp_1.1.1 uses VM inv eng 8 on hub 0
[98008.087206] amdgpu 0000:07:00.0: amdgpu: ring comp_1.2.1 uses VM inv eng 9 on hub 0
[98008.087207] amdgpu 0000:07:00.0: amdgpu: ring comp_1.3.1 uses VM inv eng 10 on hub 0
[98008.087208] amdgpu 0000:07:00.0: amdgpu: ring kiq_2.1.0 uses VM inv eng 11 on hub 0
[98008.087209] amdgpu 0000:07:00.0: amdgpu: ring sdma0 uses VM inv eng 0 on hub 1
[98008.087209] amdgpu 0000:07:00.0: amdgpu: ring vcn_dec uses VM inv eng 1 on hub 1
[98008.087210] amdgpu 0000:07:00.0: amdgpu: ring vcn_enc0 uses VM inv eng 4 on hub 1
[98008.087211] amdgpu 0000:07:00.0: amdgpu: ring vcn_enc1 uses VM inv eng 5 on hub 1
[98008.087212] amdgpu 0000:07:00.0: amdgpu: ring jpeg_dec uses VM inv eng 6 on hub 1
[98008.089331] amdgpu 0000:07:00.0: amdgpu: recover vram bo from shadow start
[98008.089334] amdgpu 0000:07:00.0: amdgpu: recover vram bo from shadow done
[98008.089348] amdgpu 0000:07:00.0: amdgpu: GPU reset(1) succeeded!
[98008.089374] [drm] Skip scheduling IBs!
[98008.089394] [drm] Skip scheduling IBs!
[98008.089403] [drm] Skip scheduling IBs!
[98008.089418] [drm] Skip scheduling IBs!
[98008.089422] [drm] Skip scheduling IBs!
[98008.089439] [drm] Skip scheduling IBs!

[98008.089460] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98008.100157] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98008.101004] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98008.116833] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98008.245337] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98008.245695] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98009.075922] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98009.076235] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98009.076859] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98009.083089] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98017.089954] amdgpu: qcm fence wait loop timeout expired
[98017.089959] amdgpu: The cp might be in an unrecoverable state due to an unsuccessful queues preemption
[98017.090523] amdgpu 0000:07:00.0: amdgpu: GPU reset begin!
[98017.171928] [drm] free PSP TMR buffer
[98017.200019] amdgpu 0000:07:00.0: amdgpu: MODE2 reset
[98017.200346] amdgpu 0000:07:00.0: amdgpu: GPU reset succeeded, trying to resume
[98017.200467] [drm] PCIE GART of 1024M enabled.
[98017.200470] [drm] PTB located at 0x000000F400900000
[98017.200839] [drm] PSP is resuming...
[98017.220872] [drm] reserve 0x400000 from 0xf41f800000 for PSP TMR
[98017.299172] amdgpu 0000:07:00.0: amdgpu: RAS: optional ras ta ucode is not available
[98017.307610] amdgpu 0000:07:00.0: amdgpu: RAP: optional rap ta ucode is not available
[98017.307612] amdgpu 0000:07:00.0: amdgpu: SECUREDISPLAY: securedisplay ta ucode is not available
[98017.307615] amdgpu 0000:07:00.0: amdgpu: SMU is resuming...
[98017.307845] amdgpu 0000:07:00.0: amdgpu: SMU is resumed successfully!
[98017.513825] [drm] kiq ring mec 2 pipe 1 q 0
[98017.514417] [drm] DMUB hardware initialized: version=0x01010019
[98017.759535] [drm] VCN decode and encode initialized successfully(under DPG Mode).
[98017.759584] [drm] JPEG decode initialized successfully.
[98017.759588] amdgpu 0000:07:00.0: amdgpu: ring gfx uses VM inv eng 0 on hub 0
[98017.759590] amdgpu 0000:07:00.0: amdgpu: ring comp_1.0.0 uses VM inv eng 1 on hub 0
[98017.759592] amdgpu 0000:07:00.0: amdgpu: ring comp_1.1.0 uses VM inv eng 4 on hub 0
[98017.759593] amdgpu 0000:07:00.0: amdgpu: ring comp_1.2.0 uses VM inv eng 5 on hub 0
[98017.759594] amdgpu 0000:07:00.0: amdgpu: ring comp_1.3.0 uses VM inv eng 6 on hub 0
[98017.759595] amdgpu 0000:07:00.0: amdgpu: ring comp_1.0.1 uses VM inv eng 7 on hub 0
[98017.759596] amdgpu 0000:07:00.0: amdgpu: ring comp_1.1.1 uses VM inv eng 8 on hub 0
[98017.759597] amdgpu 0000:07:00.0: amdgpu: ring comp_1.2.1 uses VM inv eng 9 on hub 0
[98017.759597] amdgpu 0000:07:00.0: amdgpu: ring comp_1.3.1 uses VM inv eng 10 on hub 0
[98017.759599] amdgpu 0000:07:00.0: amdgpu: ring kiq_2.1.0 uses VM inv eng 11 on hub 0
[98017.759600] amdgpu 0000:07:00.0: amdgpu: ring sdma0 uses VM inv eng 0 on hub 1
[98017.759601] amdgpu 0000:07:00.0: amdgpu: ring vcn_dec uses VM inv eng 1 on hub 1
[98017.759602] amdgpu 0000:07:00.0: amdgpu: ring vcn_enc0 uses VM inv eng 4 on hub 1
[98017.759602] amdgpu 0000:07:00.0: amdgpu: ring vcn_enc1 uses VM inv eng 5 on hub 1
[98017.759603] amdgpu 0000:07:00.0: amdgpu: ring jpeg_dec uses VM inv eng 6 on hub 1
[98017.761713] amdgpu 0000:07:00.0: amdgpu: recover vram bo from shadow start
[98017.761716] amdgpu 0000:07:00.0: amdgpu: recover vram bo from shadow done
[98017.761730] amdgpu 0000:07:00.0: amdgpu: GPU reset(2) succeeded!
```

At this point my sway/wayland session was also mostly unresponsive. I switched to a different virtual console. I noticed that there it would now also periodically spit out these messages (as in dmesg), number of "callbacks surpressed" and lines varying:

```
[98099.628256] amdgpu_cs_ioctl: 1717 callbacks suppressed
[98099.628260] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98099.631175] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98099.634180] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98099.637359] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98099.640424] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98099.643853] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98099.647539] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98099.650553] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98099.653748] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
[98099.657031] [drm:amdgpu_cs_ioctl [amdgpu]] *ERROR* Failed to initialize parser -125!
```

Once I killed `resolve` I could leave the wayland session via the sway UI, but until I did so the screen was covered with many visual glitches (this started to happen after re-rentering from vconsole).
