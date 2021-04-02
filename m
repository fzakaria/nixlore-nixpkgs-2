From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: devendor libbpf
Date: Fri, 02 Apr 2021 20:47:30 +0000
Message-ID: <118121.c812707961@nixpkgs.nixlore.dev>
In-Reply-To: <118121@nixpkgs.nixlore.dev>
References: <118121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118121#issuecomment-812707961
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible I've misunderstood something but I'm not inclined to accept this patch. It simply removes support for many kernels and users, and has little upside. When it still builds where it shouldn't, it's discovered this is only the case due to some spooky action-at-a-distance interaction between the include priorities of glibc, the linux kernel, and libbpf, and all of them duplicating things, apparently? This is all just too fragile to rely on I'm afraid, unless we have a solid grasp of *what* is supposed to be happening.

I understand the desire to remove vendored dependencies in general, but the solution here seems to be unequivocally worse than the problem itself.
