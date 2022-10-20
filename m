From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cudatoolkit: introduce 11.8.0
Date: Thu, 20 Oct 2022 21:35:40 +0000
Message-ID: <194705.c1286182895@nixpkgs.nixlore.dev>
In-Reply-To: <194705@nixpkgs.nixlore.dev>
References: <194705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194705#issuecomment-1286182895
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now seeing build failures with cuDNN:
```
❯ nix-build -A cudaPackages.cudnn
these 2 derivations will be built:
  /nix/store/jr4j41x50wfjvm141x6gd4dnpf5gbj28-cudnn-linux-x86_64-8.6.0.163_cuda11-archive.tar.xz.drv
  /nix/store/jnn8s0baxw295hsvdxbbavpiqkyg50w9-cudatoolkit-11-cudnn-8.6.0.drv
building '/nix/store/jr4j41x50wfjvm141x6gd4dnpf5gbj28-cudnn-linux-x86_64-8.6.0.163_cuda11-archive.tar.xz.drv'...

trying https://developer.download.nvidia.com/compute/redist/cudnn/v8.6.0/local_installers/11.7/cudnn-linux-x86_64-8.6.0.163_cuda11-archive.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   445    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download cudnn-linux-x86_64-8.6.0.163_cuda11-archive.tar.xz from any mirror
error: builder for '/nix/store/jr4j41x50wfjvm141x6gd4dnpf5gbj28-cudnn-linux-x86_64-8.6.0.163_cuda11-archive.tar.xz.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://developer.download.nvidia.com/compute/redist/cudnn/v8.6.0/local_installers/11.7/cudnn-linux-x86_64-8.6.0.163_cuda11-archive.tar.xz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   445    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download cudnn-linux-x86_64-8.6.0.163_cuda11-archive.tar.xz from any mirror
       For full logs, run 'nix log /nix/store/jr4j41x50wfjvm141x6gd4dnpf5gbj28-cudnn-linux-x86_64-8.6.0.163_cuda11-archive.tar.xz.drv'.
error: 1 dependencies of derivation '/nix/store/jnn8s0baxw295hsvdxbbavpiqkyg50w9-cudatoolkit-11-cudnn-8.6.0.drv' failed to build
```
@dguibert could you take a look?
