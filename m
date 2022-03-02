From: "Istvan91" <Istvan91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/polkit: don't enable by default
Date: Wed, 02 Mar 2022 15:57:46 +0000
Message-ID: <156858.c1057088724@nixpkgs.nixlore.dev>
In-Reply-To: <156858@nixpkgs.nixlore.dev>
References: <156858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156858#issuecomment-1057088724
X-GitHub-Login: Istvan91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm reading all of this and the question keeps getting louder: where are things heading? Is there upstream appetite in systemd/logind or further moving away or avoiding from polkit? What if systemd's behavior were more easily controlled at runtime? wlroot's support for non-logind backends seems to indicate there's support for... avoiding certain components, maybe there's other efforts around this area?

I don't see systemd moving away from polkit, and the current behaviour seems sane to me. The non-logind backends statically grant the necessary permissions to wlroots - there isn't that much from the wlroot side to support, it just needs something that will give it access to KMS/DRM.
The best I can think of is adding an option to logind to force the polkit-less behaviour when the polkit daemon is not available.

> Also, can we explicitly list out the benefits of achieving polkit-less "server" builds vs just splitting off pkexec?

Less software to install + no possible privilege escalation: neither through bugs, nor through misconfiguration of component (which is not needed in the first place) 

> I think if we enabled polkit when services.xserver.enable = true; we would cover all desktop setups that need it, right?

Which is not intuitive if you are running a wayland only environment:. Those would currently affected most: Many rely either directly or indirectly on logind.

Splitting packages in nixpkgs to have a polkit and polkit-less variant is imho not feasible. So that leaves only two practical options:
1. disable polkit by default and have it included via the module system if necessary
2. leave everything as it is: polkit enabled by default let give the user the option to disable it

Option 1 does need some work though: Not all packages which require polkit have a module (e.g. "River" was mentioned earlier) and it would be a breaking change for users who depended on the automatic inclusion of polkit. As it is this patchset is currently not enough, because it only works for packages which are somehow represented as a module.

> On non-GUI setups, the worst disabling polkit does is make systemd tools unable to escalate when there is insufficient privilege, right?

Well, there are some applications, which (optionally) use polkit and technically do not require any GUI. CUPS is the first thing which comes to my mind.
Also there are some use cases which are better solved by polkit than by sudo. But I guess in such cases people write their own polkit rules and would be able to enable it explicitly.
