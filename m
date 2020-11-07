From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: Attempt to upgrade the drivers with a minimal rebuild impact
Date: Sat, 07 Nov 2020 20:30:17 +0000
Message-ID: <100712.c723491820@nixpkgs.nixlore.dev>
In-Reply-To: <100712@nixpkgs.nixlore.dev>
References: <100712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100712#issuecomment-723491820
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat what do you think about this? Is this worth a shot or a stupid idea?

I guess there are the following drawbacks:
- Nothing in Nixpkgs should use `mesa_drivers` as a dependency (might be avoidable, e.g. at least CI should complain if we define it as alias)
- Everyone who overrides `hardware.opengl.package` won't get patch releases anymore
- `mesa` might lack some changes (e.g. if `libgbm` changes)
