From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Wed, 06 Dec 2023 23:02:27 +0000
Message-ID: <256324.c1843827220@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1843827220
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm comparing the outputs now (mostly concerned with `nix-support/` contents, I guess). Here's how: https://gist.github.com/SomeoneSerge/5aaa1731e021741e9041fa3fe3b8dd53#file-diff-structured-attrs-nix-L48-L62
```
❯ nix run -f ~/Unsorted/diff-structured-attrs.nix nix-diffoscope -- ../nixpkgs-ref/ ./. cudaPackages.cuda_nvcc.dev '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; enableForwardCompat = false; allowUnfree = true;
...
│ │ +/nix/store/b74yl3dd3pjdf29407pxqs9s4kiyncap-setup-cuda-hook 
│ │ -/nix/store/m4v7gr6s82ykapwwagp93akpjzngf8mn-setup-cuda-hook
❯ nix run -f ~/Unsorted/diff-structured-attrs.nix nix-diffoscope -- ../nixpkgs-ref/ ./. cudaPackages.setupCudaHook '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; enableForwardCompat = false; allowUnfree = true; }'
...
│ │ +    local cudartFlags="-I/nix/store/xmvajrjmzs3q5g9zp3x537sll1jh9j1l-cuda_cudart-11.8.89/include -L/nix/store/xmvajrjmzs3q5g9zp3x537sll1jh9j1l-cuda_cudart-11.8.89/lib -L/nix/store/gv2rsq5cz8sxz3lzxyj6lygyq8rwv0nh-cuda_cudart-11.8.89-static/lib"
│ │ -    local cudartFlags="-I/nix/store/fgcyghd5l1l5wrnlcq4cfilb9m2znqfj-cuda_cudart-11.8.89/include -L/nix/store/fgcyghd5l1l5wrnlcq4cfilb9m2znqfj-cuda_cudart-11.8.89/lib -L/nix/store/1xd2v37q3grfv4fngzmzsqissdlb0z09-cuda_cudart-11.8.89-static/lib"
❯ nix run -f ~/Unsorted/diff-structured-attrs.nix nix-diffoscope -- ../nixpkgs-ref/ ./. cudaPackages.saxpy '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; enableForwardCompat = false; allowUnfree = true; }'                                                               
# diffoscope /nix/store/5gcl3r0q3fb05jvqrimhvawc9av6k1s2-saxpy-unstable-2023-07-11 /nix/store/35z3s25kbj9jyschzj0f3ax9d7vp9cw8-saxpy-unstable-2023-07-11
...
```
As far as I can see, all the basic stuff is preserved save for the hashes!
