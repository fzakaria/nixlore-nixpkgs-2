From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch: Fix performance problem on darwin
Date: Fri, 10 Mar 2023 10:08:44 +0000
Message-ID: <220017.c1463571498@nixpkgs.nixlore.dev>
In-Reply-To: <220017@nixpkgs.nixlore.dev>
References: <220017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220017#issuecomment-1463571498
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but build failed on both x86_64-linux and x86_64-darwin

Turns out if I'm not logged in in the browser I can't see the workflow logs. But I see that you override blas globally. Just in case the build fails before torch (in some of the dependencies): it could be sufficient for the test that we only pass the mkl blas to torch (we did that on x86 Linux in the linked issue once and it worked)
