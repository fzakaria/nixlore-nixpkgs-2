From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.pkgs.{torch,triton}: two copies of llvm in the closure
Date: Sun, 12 Nov 2023 16:26:53 +0000
Message-ID: <256571.c1807175369@nixpkgs.nixlore.dev>
In-Reply-To: <256571@nixpkgs.nixlore.dev>
References: <256571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256571#issuecomment-1807175369
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah. I didn't realize we had to use ``python3.withPackages`` for this.
Regular ``torch`` and ``torchWithCuda`` should be fine.
``torchWithRocm`` unfortunately will have to stay with two copies, because we can't build ``openai-triton`` on ``rocm-llvm`` reliably. Thus, I don't think the issue needs to be reopened.
