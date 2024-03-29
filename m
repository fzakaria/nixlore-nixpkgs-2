From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Fri, 29 Mar 2024 14:55:46 +0000
Message-ID: <241558.c2027349846@nixpkgs.nixlore.dev>
In-Reply-To: <241558@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#issuecomment-2027349846
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry to say that I'm unable to test on mac.

The failure is expected

* https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.gradio.x86_64-darwin
* https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.gradio.aarch64-darwin
* https://hydra.nixos.org/job/nixpkgs/trunk/python311Packages.gradio.x86_64-darwin
* https://hydra.nixos.org/job/nixpkgs/trunk/python311Packages.gradio.aarch64-darwin

The error printout you provided cuts of too early, but hydra did [get the same error](https://cache.nixos.org/log/5cklgs2m03wiz1war6pv92hdivlm6qqx-python3.12-gradio-client-0.10.1.drv). It fails to [read this attribute](https://github.com/gradio-app/gradio/blob/7bbc3b62bf85af2d2230e5f7539efb7f1f0007a1/client/python/gradio_client/utils.py#L120), which makes no sense. It may be a circular import problem where `utils` is only partially evaluated, and this i cannot fix trivially

Consider overriding the package with `doCheck = False`, or opening an issue
