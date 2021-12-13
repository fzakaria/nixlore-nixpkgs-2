From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ananicy-Cpp workaround doesn't need to be enabled
Date: Mon, 13 Dec 2021 21:45:16 +0000
Message-ID: <150060.c992938483@nixpkgs.nixlore.dev>
In-Reply-To: <150060@nixpkgs.nixlore.dev>
References: <150060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150060#issuecomment-992938483
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin I saw that, thank you very much. You beat me to it 😛 
I think you should keep `enableUnifiedCgroupHierarchy = false`, or perhaps only enable it if containers are used? (as they can benefit from `cgroup2`).  
The idea would be that 'containers.enabled = true --> enableUnifiedCgroupHierarchy = true --> workaround = true`, or `containers.enabled = false --> enableUnifiedCgroupHierarchy = false --> workaround = false`.

It should also be overridable in case someone needs to change something.

By the way, I found no way to add new `types` or `cgroups` without overriding the package.
Maybe you could add an `extraTypes` and `extraCgroups` attributes to the module?
