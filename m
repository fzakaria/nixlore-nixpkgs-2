From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Thu, 11 Nov 2021 07:25:46 +0000
Message-ID: <144253.c966053539@nixpkgs.nixlore.dev>
In-Reply-To: <144253@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#issuecomment-966053539
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This test fails for me on an AMD Epyc machine: `FAIL: test_n3_cis_ewald (test_ci.KnownValues)`.

Naw, that's not so good :disappointed: Can confirm this also happens reproducibly on my i7-7700K, but it works perfectly fine on a Skylake Xeon-W at work. I wonder if we run into something like #59708 again. I will build with MKL just for testing and see if this changes anything. Otherwise I have no better idea than disabling this test and open a bug upstream?



> I also noticed that the build of libxc increased significantly.

Yes, this is unfortunately the price to pay for higher order derivatives, that PySCF requires. By default LibXC builds with first and second derivatives, but I had to enable at least the 3rd derivatives.
