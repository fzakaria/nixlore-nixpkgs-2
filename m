From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrome/chromium doesn't launch correctly and breaks other running programs
Date: Wed, 02 Mar 2022 16:06:10 +0000
Message-ID: <162499.c1057097318@nixpkgs.nixlore.dev>
In-Reply-To: <162499@nixpkgs.nixlore.dev>
References: <162499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162499#issuecomment-1057097318
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:

I was hesitant to ping you since you dont use chrome but I also have the issue with chromium @primeos 

Also since this is pulled from the cache and my pipewire overlay isn't in any config files it's the non overridden pipewire

```
λ nix repl
Welcome to Nix 2.6.1. Type :? for help.

nix-repl> :lf .

nix-repl> inputs.nixpkgs.narHash
"sha256-ILKckkiG074t3a0pwaPLjio8zVWgowpEp7AUwI5HjHE="

nix-repl> inputs.nixpkgs.rev
"18bd82edcc752d6a0e6cce1401ba0c81353a03ca"

λ echo $NIX_PATH
/home/jk/.nix-defexpr/channels:nixpkgs=/nix/store/c2kq57hv8hlnv43x5yvf64drfix1bnhq-source:home-manager=/nix/store/1df131fdshngr3ydw2l98isy81rw2p4s-source:nixpkgs-master=/nix/store/wla7if4f3hf6csdilz9hf7jbj7n945ss-source:nur=/nix/store/i8wxlnmf6n8ikj9jvwb9zdw8k99gjn34-source

λ nix path-info /nix/store/c2kq57hv8hlnv43x5yvf64drfix1bnhq-source --json | jq
[
  {
    "path": "/nix/store/c2kq57hv8hlnv43x5yvf64drfix1bnhq-source",
    "narHash": "sha256-ILKckkiG074t3a0pwaPLjio8zVWgowpEp7AUwI5HjHE=",
    "narSize": 113198936,
    "references": [],
    "ca": "fixed:r:sha256:0wcc8y7c055hlx20m8x0ap6kqalfrfiw2addvlnvxlw69299rci0",
    "registrationTime": 1646226957
  }
]

λ nix-shell -p chromium
these 7 paths will be fetched (95.30 MiB download, 422.96 MiB unpacked):
  /nix/store/3qja81afrdx04rfpcapjzfpz7p2n210h-libpng-1.6.37
  /nix/store/8crlfv7s2xzjh7c1dhh8h57vap7y9csf-chromium-unwrapped-98.0.4758.102-sandbox
  /nix/store/aaj8frg5wrqfksphhnfkrwy0vgvch70i-chromium-unwrapped-98.0.4758.102
  /nix/store/b8fpbv6v4jmqa1n0c3h00kvbc9m53gnc-chromium-98.0.4758.102
  /nix/store/irscclymqrrb3zj7bi1h1mrj8r42jc00-pipewire-0.3.45-lib
  /nix/store/kdlavl97v7x65sx9hn3y2nwsdcm0b70g-libfreeaptx-0.1.1
  /nix/store/yjlpfxms4v35rhk0aj24rn5x5yqvdp9m-chromium-98.0.4758.102-sandbox
copying path '/nix/store/8crlfv7s2xzjh7c1dhh8h57vap7y9csf-chromium-unwrapped-98.0.4758.102-sandbox' from 'https://cache.nixos.org'...
copying path '/nix/store/kdlavl97v7x65sx9hn3y2nwsdcm0b70g-libfreeaptx-0.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/3qja81afrdx04rfpcapjzfpz7p2n210h-libpng-1.6.37' from 'https://cache.nixos.org'...
copying path '/nix/store/irscclymqrrb3zj7bi1h1mrj8r42jc00-pipewire-0.3.45-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/yjlpfxms4v35rhk0aj24rn5x5yqvdp9m-chromium-98.0.4758.102-sandbox' from 'https://cache.nixos.org'...
copying path '/nix/store/aaj8frg5wrqfksphhnfkrwy0vgvch70i-chromium-unwrapped-98.0.4758.102' from 'https://cache.nixos.org'...
copying path '/nix/store/b8fpbv6v4jmqa1n0c3h00kvbc9m53gnc-chromium-98.0.4758.102' from 'https://cache.nixos.org'...

[nix-shell:~]$ chromium
Maximum number of clients reachedlibva error: /run/opengl-driver/lib/dri/nvidia_drv_video.so init failed
[59988:60140:0302/160030.530195:ERROR:object_proxy.cc(623)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[59988:60140:0302/160030.531092:ERROR:object_proxy.cc(623)] Failed to call method: org.freedesktop.UPower.GetDisplayDevice: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[59988:60140:0302/160030.532047:ERROR:object_proxy.cc(623)] Failed to call method: org.freedesktop.UPower.EnumerateDevices: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
```

a log with [`--enable-logging=stderr --v=1`](https://www.chromium.org/for-testers/enable-logging/)

[error.log](https://github.com/NixOS/nixpkgs/files/8171094/error.log)
