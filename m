From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hy.withPackages: override meta.mainProgram
Date: Tue, 18 Oct 2022 20:30:17 +0000
Message-ID: <196384.c1282967449@nixpkgs.nixlore.dev>
In-Reply-To: <196384@nixpkgs.nixlore.dev>
References: <196384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196384#issuecomment-1282967449
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem, that I see with that is, that we are also inheriting the `license` attribute. This means we are effectively stating that this combination of packages has the same license as `hy` itself. I would propose to set the `license` attribute to `null` at least.

>  passthru = hy.passthru; # so we can call `(hy.withPackages (_: [])).withPackages`, not that this work as expected though

Should we leave it out until it works then?
