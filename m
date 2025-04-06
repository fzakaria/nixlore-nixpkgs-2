From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartctl_exporter ignores nvme devices by default
Date: Sun, 06 Apr 2025 08:26:56 +0000
Message-ID: <210041.c2781304771@nixpkgs.nixlore.dev>
In-Reply-To: <210041@nixpkgs.nixlore.dev>
References: <210041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210041#issuecomment-2781304771
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danielgafni: I'm guessing it's either a regression on nixpkgs-unstable (because I have metrics for NVMe devices on nixos-24.11), or the fact that some devices still can be "Permission denied" for some reason. I'm saying that because on my system I see this:

```
Apr 06 10:21:15 srv1 smartctl_exporter[2288]: time=2025-04-06T08:21:15.279Z level=WARN source=readjson.go:71 msg="S.M.A.R.T. output reading" err="exit status 2" device="/dev/sdf;auto (sdf)"                                                                                             
Apr 06 10:21:15 srv1 smartctl_exporter[2288]: time=2025-04-06T08:21:15.279Z level=ERROR source=readjson.go:135 msg="Device open failed, device did not return an IDENTIFY DEVICE structure, or device is in a low-power mode" device="/dev/sdf;auto (sdf)"                                
Apr 06 10:21:15 srv1 smartctl_exporter[2288]: time=2025-04-06T08:21:15.279Z level=ERROR source=readjson.go:167 msg="Smartctl open device: /dev/sdf failed: Permission denied"
```

On my system /dev/sdf is a drive that is passed through to a VM.
