From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helmfile does not recognize helm plugins
Date: Thu, 27 Apr 2023 17:46:07 +0000
Message-ID: <217768.c1526091749@nixpkgs.nixlore.dev>
In-Reply-To: <217768@nixpkgs.nixlore.dev>
References: <217768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217768#issuecomment-1526091749
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first glance, I don't like the idea of `wrapHelm` overreaching like that, but I do like `passthru.pluginsDir`. Perhaps we could add `helmPluginsDir ? kubernetes-helm.passthru.pluginsDir` to the helmfile args? Would anyone be willing to open a PR? Admittedly we're still using helmfile 0.145.2 at work, so haven't run into this issue yet, but it will soon be mission-critical for me too, so I'll happily test a PR.
