From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: fix egl-wayland loading
Date: Fri, 15 Oct 2021 03:45:20 +0000
Message-ID: <139354.c943961731@nixpkgs.nixlore.dev>
In-Reply-To: <139354@nixpkgs.nixlore.dev>
References: <139354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139354#issuecomment-943961731
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfmoraes sounds about right. I think we should consider having another module option somewhere to enable "installing" a different `egl-wayland` to that dir with a higher priority than the nvidia driver.

That way the nvidia driver can do what it is supposed to do, but NixOS users have an option for overriding that by getting their own egl-wayland loaded first.

But, that can definitely be separate, presumably making your JSON lexi-sort before "10_nvidia_wayland.json" would enable your exact setup to continue, even with this PR.
