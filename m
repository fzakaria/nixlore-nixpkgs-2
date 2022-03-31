From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cupy: fix broken
Date: Thu, 31 Mar 2022 07:32:31 +0000
Message-ID: <166276.c1084202029@nixpkgs.nixlore.dev>
In-Reply-To: <166276@nixpkgs.nixlore.dev>
References: <166276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166276#issuecomment-1084202029
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cudnn_8_3_cudatoolkit_11` fails to build on master ATM, will look into it

```
$ nix build .#cudnn_8_3_cudatoolkit_11_5 --impure
warning: Git tree '/home/me/nix/nixpkgs' is dirty
error: builder for '/nix/store/lw325cky1s7j0r7l8mmj465infp5mf0x-cudnn-linux-x86_64-8.3.2.44_cuda11.5-archive.tar.xz.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://developer.download.nvidia.com/compute/redist/cudnn/v8.3.2/local_installers/11.5/cudnn-linux-x86_64-8.3.2.44_cuda11.5-archive.tar.xz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0   445    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download cudnn-linux-x86_64-8.3.2.44_cuda11.5-archive.tar.xz from any mirror
       For full logs, run 'nix log /nix/store/lw325cky1s7j0r7l8mmj465infp5mf0x-cudnn-linux-x86_64-8.3.2.44_cuda11.5-archive.tar.xz.drv'
```
