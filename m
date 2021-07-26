From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-docker fails when intel-driver is used for xserver because libnvidia-ml.so.1 is not found
Date: Mon, 26 Jul 2021 20:44:30 +0000
Message-ID: <131608.c887013784@nixpkgs.nixlore.dev>
In-Reply-To: <131608@nixpkgs.nixlore.dev>
References: <131608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131608#issuecomment-887013784
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @cpcloud. Thank you for the fast response. I think I just found the underlying problem: 

I was using intel driver for xserver, so nvidia-libraries were not linked to /run/opengl-driver/lib. However, the patch-script (`nixpkgs/pkgs/applications/virtualization/libnvidia-container/libnvc-ldconfig-and-path-fixes.patch`) makes nvidia-container to search for the libraries in /run/opengl-driver/lib...

Do you have an idea what would be the right way to fix this? 


Unfortunately, now that I found a workaround (which is using the nvidia driver for xserver instead of intel), the problem is still not resolved. Since it is another issue, I will open another GH issue for it though. 

( Note 1: I was always trying both `hello-world` and the official nvidia-cuda container with nvidia-smi. The results were always the same. I also tried the command you provided, but again got the same error
Note 2: I am fairly convinced that the **host** version of the libnvidia-container does need to find the driver. However it might be that the container itself ALSO needs it.)
