From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages: unbreak new kernels on 32-bit platforms
Date: Mon, 11 Jul 2022 23:06:32 +0000
Message-ID: <178256.c1181027746@nixpkgs.nixlore.dev>
In-Reply-To: <178256@nixpkgs.nixlore.dev>
References: <178256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178256#issuecomment-1181027746
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I tested just changing from libelf to elfutils with libbpf 0.7.0 and that seemed to fix it for me as well; so I'd say it's a libelf bug.

my understanding is that libelf is a more generic (older, no longer maintained -- libelf 0.8.13 hasn't had any update since 2009!!!) implementation, and elfutils is somewhat linux-specific and came as a drop-in replacement (with elfutils-libelf) implementing extra features.
I had to change it for libbpf because it started using these extra features, but it looks like elfutils isn't as linux-specific as I thought so it might be worth trying to slowly deprecate libelf if we can get replacements running... At the very least I'm pretty sure using libelf for libbpf was an honest mistake, kernel builds usually require elfutils so I'd expect nobody in bpf-land expected libelf to be used.
