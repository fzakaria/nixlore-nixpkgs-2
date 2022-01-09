From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: provide a typed interface to Exec directives
Date: Sun, 09 Jan 2022 19:37:23 +0000
Message-ID: <154154.c1008360702@nixpkgs.nixlore.dev>
In-Reply-To: <154154@nixpkgs.nixlore.dev>
References: <154154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154154#issuecomment-1008360702
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some abstractions are good. Some aren't. I think `script`, `preStart`, `postStart`, and `environment` are pretty simple to understand and almost directly map to `systemd` declarations - because they don't do much. These declarations also keep us pretty close to upstream units, to such a degree that we can often just add `systemd.packages = [ pkgs.foo ];` and be done with it.

When we start adding complex abstractions we make ourselves even more alien to the rest of the gnu/linux ecosystem and their developers. We increase the already incredibly steep learning curve with ecosystem specific knowledge that isn't transferable at all.

This is ok, but we have to ask ourselves "is it worth it?" every time we do. So I ask: is this abstraction worth it? Or are we better off taking another route?
