From: "nealfennimore" <nealfennimore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Thu, 09 Oct 2025 18:54:43 +0000
Message-ID: <230623.c3387133933@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-3387133933
X-GitHub-Login: nealfennimore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the purpose of 02-libbpf-bootstrap.patch? It looks like it's patching out network requests to me, but I could be wrong.

Yes, precisely. I believe libbpf came in at 4.12 and it was downloading those packages during the nix build phase, so it would just error because of not having network access. They're captured in: https://github.com/nealfennimore/wazuh.nix/blob/main/pkgs/wazuh-agent.nix#L43

> Similarly, can someone walk through the changes in 01-makefile-patch.patch and state the reason behind the changes? Most of them I think I understand, but I'd prefer to have the explanation by someone who knows the reasoning better. Particularly I'm curious about Privsep_SetUser and SetGroup - I'm hesitant to mess with anything regarding perms unless I fully understand the reasoning behind it.

I'm not sure about this one, I think it was built on an old patch from a while back. I'm also curious as to those privsep changes. Maybe `nixbld` id was throwing it off?

> In the mkService function "/run/current-system/sw/bin" and "/run/wrappers/bin" are added to path - why is this? Generally services have paths isolated from the system as a whole, is this required for wazuh to scan system binaries or something?

I think @paulvictor and his team would be able to answer this

> Why is /var/ossec outside of the store? I don't have the server set up yet so I haven't been able to test, if anyone knows which directories need to be writeable/other details about the current implementation those would be helpful.

This would take more auditing, there's a lot that's going on in `/var/ossec`. It would be great if this could become the state directory, but the agent (and the server) have strong dependency on this path.
