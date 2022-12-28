From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HIP: can't use GPU with official Tensorflow or PyTorch ROCM containers with Ryzen 5600G
Date: Wed, 28 Dec 2022 11:45:46 +0000
Message-ID: <207109.c1366591028@nixpkgs.nixlore.dev>
In-Reply-To: <207109@nixpkgs.nixlore.dev>
References: <207109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207109#issuecomment-1366591028
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that Docker gets into way anymore that much here, because right device nodes appear to be bound from host, and stock seccomp profile which could block syscalls is disabled as well (`seccomp=unconfined`). `docker run` configuration is following what upstream wiki says, unless they're out of date, it should work exactly the same.

Have you looked into stable-diffusion-webui issues about those segfaults? Maybe those give few pointers:
- `https://github.com/AUTOMATIC1111/stable-diffusion-webui/issues/6032`
- `https://github.com/AUTOMATIC1111/stable-diffusion-webui/issues/4870`

I'm afraid I'm not able to give much insight about this myself, as I don't have CUDA/ROCm capable GPU (...unless Steam Deck APU?).
