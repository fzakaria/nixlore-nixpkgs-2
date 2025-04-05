From: "danielgafni" <danielgafni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartctl_exporter ignores nvme devices by default
Date: Sat, 05 Apr 2025 19:58:42 +0000
Message-ID: <210041.c2781063619@nixpkgs.nixlore.dev>
In-Reply-To: <210041@nixpkgs.nixlore.dev>
References: <210041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210041#issuecomment-2781063619
X-GitHub-Login: danielgafni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue for me. My nixpkgs commit is `e3e32b642a31e6714ec1b712de8c91a3352ce7e1`. 

```
Apr 05 22:53:12 DanPC smartctl_exporter[2566958]: time=2025-04-05T19:53:12.828Z level=ERROR source=readjson.go:167 msg="Smartctl open device: /dev/nvme0 failed: Permission denied"
Apr 05 22:53:12 DanPC smartctl_exporter[2566958]: time=2025-04-05T19:53:12.839Z level=WARN source=readjson.go:71 msg="S.M.A.R.T. output reading" err="exit status 2" device="/dev/nvme1;nvme (nvme1)"
Apr 05 22:53:12 DanPC smartctl_exporter[2566958]: time=2025-04-05T19:53:12.839Z level=ERROR source=readjson.go:135 msg="Device open failed, device did not return an IDENTIFY DEVICE structure, or device is in a low-power mode" device="/dev/nvme1;nvme (nvm>
Apr 05 22:53:12 DanPC smartctl_exporter[2566958]: time=2025-04-05T19:53:12.839Z level=ERROR source=readjson.go:167 msg="Smartctl open device: /dev/nvme1 failed: Permission denied"
Apr 05 22:53:22 DanPC smartctl_exporter[2566958]: time=2025-04-05T19:53:22.826Z level=WARN source=readjson.go:71 msg="S.M.A.R.T. output reading" err="exit status 2" device="/dev/nvme0;nvme (nvme0)"
Apr 05 22:53:22 DanPC smartctl_exporter[2566958]: time=2025-04-05T19:53:22.826Z level=ERROR source=readjson.go:135 msg="Device open failed, device did not return an IDENTIFY DEVICE structure, or device is in a low-power mode" device="/dev/nvme0;nvme (nvm>
Apr 05 22:53:22 DanPC smartctl_exporter[2566958]: time=2025-04-05T19:53:22.826Z level=ERROR source=readjson.go:167 msg="Smartctl open device: /dev/nvme0 failed: Permission denied"
```
