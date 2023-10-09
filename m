From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: avoid LD_LIBRARY_PATH leaks
Date: Mon, 09 Oct 2023 12:30:01 +0000
Message-ID: <257890.c1752921160@nixpkgs.nixlore.dev>
In-Reply-To: <257890@nixpkgs.nixlore.dev>
References: <257890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257890#issuecomment-1752921160
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately breaks Rider:
```
/nix/store/k8pzjkvfprrfv16hshzyca6w0zplgc3h-rider-2023.2.1/rider/lib/ReSharperHost/linux-x64/Rider.Backend --runtimeconfig /nix/store/k8pzjkvfprrfv16hshzyca6w0zplgc3h-rider-2023.2.1/rider/lib/ReSharperHost/Rider.Backend.netcore.runtimeconfig.json --Port=43143 --enablecpp
/nix/store/k8pzjkvfprrfv16hshzyca6w0zplgc3h-rider-2023.2.1/rider/lib/ReSharperHost/linux-x64/Rider.Backend: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```
