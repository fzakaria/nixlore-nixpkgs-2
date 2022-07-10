From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hashcat not detecting AMD's OpenCL
Date: Sun, 10 Jul 2022 23:07:51 +0000
Message-ID: <144879.c1179818270@nixpkgs.nixlore.dev>
In-Reply-To: <144879@nixpkgs.nixlore.dev>
References: <144879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144879#issuecomment-1179818270
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this has been fixed in 22.05. All I did was adding
```
hardware.opengl.extraPackages = with pkgs; [ rocm-opencl-icd rocm-opencl-runtime ];
```
and hashcat found the gpu.
