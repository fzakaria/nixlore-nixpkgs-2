From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Thu, 09 Oct 2025 17:32:33 +0000
Message-ID: <230623.c3386880814@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-3386880814
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noted! Thanks for the input everyone. If anyone has the hub running via docker on NixOS already and doesn't mind sharing the relevant config that would also be helpful; again not absolutely necessary but would definitely speed up the process.

@nealfennimore and @paulvictor, some questions for you:

- What's the purpose of `02-libbpf-bootstrap.patch`? It looks like it's patching out network requests to me, but I could be wrong.
- Similarly, can someone walk through the changes in `01-makefile-patch.patch` and state the reason behind the changes? Most of them I think I understand, but I'd prefer to have the explanation by someone who knows the reasoning better. Particularly I'm curious about `Privsep_SetUser` and `SetGroup` - I'm hesitant to mess with anything regarding perms unless I fully understand the reasoning behind it.
- In the `mkService` function `"/run/current-system/sw/bin"` and `"/run/wrappers/bin"` are added to `path` - why is this? Generally services have paths isolated from the system as a whole, is this required for wazuh to scan system binaries or something?
- Why is `/var/ossec` outside of the store? I don't have the server set up yet so I haven't been able to test, if anyone knows which directories need to be writeable/other details about the current implementation those would be helpful.
