From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: Patch out default boost search paths
Date: Sat, 17 Oct 2020 22:10:35 +0000
Message-ID: <100850.c711086461@nixpkgs.nixlore.dev>
In-Reply-To: <100850@nixpkgs.nixlore.dev>
References: <100850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100850#issuecomment-711086461
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would not this path still be picked up https://github.com/mensinda/meson/blob/66d3747efef9343ce2d98d24fe9be47c2432a941/mesonbuild/dependencies/boost.py#L690? Or is the Nixpkgs’s compiler returning nothing?

It seems to work, I suspect that nixpkgs' gcc is patched enough for that. Concretely with this fix I get as expected:

```
Run-time dependency Boost (missing: filesystem, program_options, serialization, system, unit_test_framework) found: NO 

meson.build:104:0: ERROR: Dependency "boost" not found
```



> Also this should go to staging.

Ah yes, done.
