From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: torchvision does not build with `cudaSupport = true` override
Date: Wed, 15 Mar 2023 17:41:58 +0000
Message-ID: <220586.c1470478318@nixpkgs.nixlore.dev>
In-Reply-To: <220586@nixpkgs.nixlore.dev>
References: <220586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220586#issuecomment-1470478318
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we need to be asserting or marking things as broken depending on cudaSupport? shouldn't it build fine either way?

So the question is, should `torchvision` use `torch.cudaSupport`, or should it accept `cudaSupport` as an argument and then possibly `assert cudaSupport -> torch.cudaSupport;`. I think that silently using `torch.cudaSupport` may be surprising to people, but then again we're discussing some furnish while the thing is broken xD
