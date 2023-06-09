From: "bclement-ocp" <bclement-ocp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Fri, 09 Jun 2023 09:10:45 +0000
Message-ID: <225743.c1584237471@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1584237471
X-GitHub-Login: bclement-ocp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _Something_ broke permanently on my `Lenovo X1 Carbon Gen 10 21CBCTO1WW`. I was in a meeting, my webcam froze, and since then it no longer works, even after rebooting multiple times. Same behavior with the updated drivers and with the old drivers: the hardware LED works but the camera output is black.

The webcam started working again, and then broke again. I have the following in `dmesg`, but not sure if it is related:

```
[121079.094793] intel-ipu6-isys intel-ipu6-isys0: PM: dpm_run_callback(): isys_suspend+0x0/0x20 [intel_ipu6_isys] returns -16
[121079.094983] intel-ipu6-isys intel-ipu6-isys0: PM: failed to suspend: error -16
[121079.116093] intel-ipu6-isys intel-ipu6-isys0: csi2-1 error: Transfer FIFO overflow
[121079.116108] intel-ipu6-isys intel-ipu6-isys0: csi2-1 error: Inter-frame long packet discarded
[121079.169995] intel-ipu6-isys intel-ipu6-isys0: csi2-1 error: Inter-frame short packet discarded
[121079.170002] intel-ipu6-isys intel-ipu6-isys0: csi2-1 error: Inter-frame long packet discarded
[121109.149380] intel-ipu6-isys intel-ipu6-isys0: PM: dpm_run_callback(): isys_suspend+0x0/0x20 [intel_ipu6_isys] returns -16
[121109.149430] intel-ipu6-isys intel-ipu6-isys0: PM: failed to suspend: error -16
[121109.333472] intel-ipu6-isys intel-ipu6-isys0: csi2-1 error: Transfer FIFO overflow
[121109.333479] intel-ipu6-isys intel-ipu6-isys0: csi2-1 error: Inter-frame short packet discarded
[121109.333481] intel-ipu6-isys intel-ipu6-isys0: csi2-1 error: Inter-frame long packet discarded
[121109.427162] intel-ipu6-isys intel-ipu6-isys0: stream off ov2740 11-0036
[172173.226775] intel-ipu6 0000:00:05.0: IPU in secure mode
[199744.490931] intel-ipu6-isys intel-ipu6-isys0: no pipe or streaming, adding to incoming
[199744.490934] intel-ipu6-isys intel-ipu6-isys0: no pipe or streaming, adding to incoming
[199744.492442] intel-ipu6-isys intel-ipu6-isys0: stream on ov2740 11-0036
[199755.906247] intel-ipu6-isys intel-ipu6-isys0: stream off ov2740 11-0036
[215775.997825] intel-ipu6 0000:00:05.0: IPU in secure mode
[258579.901323] intel-ipu6 0000:00:05.0: IPU in secure mode
[269288.389716] intel-ipu6 0000:00:05.0: IPU in secure mode
[282344.582686] intel-ipu6 0000:00:05.0: IPU in secure mode
[310841.733375] intel-ipu6 0000:00:05.0: IPU in secure mode
[344153.479298] intel-ipu6 0000:00:05.0: IPU in secure mode
[346776.903361] intel-ipu6 0000:00:05.0: IPU in secure mode
[349140.396123] intel-ipu6-isys intel-ipu6-isys0: no pipe or streaming, adding to incoming
[349140.396127] intel-ipu6-isys intel-ipu6-isys0: no pipe or streaming, adding to incoming
[349140.397397] intel-ipu6-isys intel-ipu6-isys0: stream on ov2740 11-0036
[349152.269755] intel-ipu6-isys intel-ipu6-isys0: stream off ov2740 11-0036
[349152.532724] intel-ipu6-isys intel-ipu6-isys0: no pipe or streaming, adding to incoming
[349152.532728] intel-ipu6-isys intel-ipu6-isys0: no pipe or streaming, adding to incoming
[349152.534157] intel-ipu6-isys intel-ipu6-isys0: stream on ov2740 11-0036
[350789.971392] intel-ipu6-isys intel-ipu6-isys0: stream off ov2740 11-0036
```

Worth noting that rebooting does not solve the issue, so I suspect there is some firmware/hardware state that gets messed up.
