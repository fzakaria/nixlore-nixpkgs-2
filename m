From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Thu, 27 Apr 2023 15:28:01 +0000
Message-ID: <227420.c1525901728@nixpkgs.nixlore.dev>
In-Reply-To: <227420@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#issuecomment-1525901728
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But in the end I think we do want dependencies to be explicit. @GaetanLepage I would suggest that we just `patchelf --add-needed` as Connor did in the linked commit (fixes torchvision), and we patch `$out/${python.sitePackages}/triton/compiler.py` to `-Wl,-L/run/opengl-driver/lib` when it tries to link `libcuda.so` (fixes torch.compile), and then we call it a week and merge?

Done !
