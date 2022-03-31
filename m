From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pytorchWithCuda: uses unsupported cudatoolkit 10.1
Date: Thu, 31 Mar 2022 21:40:53 +0000
Message-ID: <166403.c1085149796@nixpkgs.nixlore.dev>
In-Reply-To: <166403@nixpkgs.nixlore.dev>
References: <166403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166403#issuecomment-1085149796
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The cudatoolkit part has been fixed in https://github.com/NixOS/nixpkgs/commit/7a01e9096e94c924374eff58ace157ba2bcbc55d on master, switching from 10.1 to 10.2. This hasn't reached nixpkgs-unstable yet.
- The cudnn part needs to be addressed (currently it's `cudnn_7_6_cudatoolkit_10_1`, which brings in its own cudatoolkit version during the build)
  - https://github.com/NixOS/nixpkgs/pull/166533 will update the default cudnn to a valid one, but we shouldn't wait for it to land and hot-fix pytorch on master first
  - In future, we must ensure that pytorch and cudnn use consistent cudatoolkit versions. Right now we can drop `cudatoolkit` argument in the `pytorch` derivation, and use the passthru attribute `cudnn.cudatoolkit`. In the longer term, this might be resolved with https://github.com/NixOS/nixpkgs/issues/163704#issuecomment-1083454974 (the "`cudaPackages`" approach)
