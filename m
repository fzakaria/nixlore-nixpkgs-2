From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lld_14 with clang_14 cannot use libstdc++.so.6: cannot open shared object file: No such file or directory
Date: Sun, 12 Feb 2023 11:45:14 +0000
Message-ID: <215260.c1427011328@nixpkgs.nixlore.dev>
In-Reply-To: <215260@nixpkgs.nixlore.dev>
References: <215260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215260#issuecomment-1427011328
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `staging-next` branch work for you? Chances are it is fixed by #213185

Happy to test whether the current staging-next branch nixpkgs would solve the issue. However, after I switch to staging-next, lld_14 and clang_14 need to compile a lot of packages when I tried to enter `nix develop` shell. Is there any way to speed up the compilation? The solutions I think of are: increase the number of parallel compilations? , looking for binaryCache for staging-next?

> increase the number of parallel compilations

`nix develop` compiles the required dependencies almost sequentially, and a lot of time is spent on "configuring xx, checking for xxx" on a single core. Is there any way to increase the scale of parallelism? (I've set big-parallel option).
