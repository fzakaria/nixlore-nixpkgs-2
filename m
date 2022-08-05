From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops fails to build.
Date: Fri, 05 Aug 2022 13:16:02 +0000
Message-ID: <147034.c1206448341@nixpkgs.nixlore.dev>
In-Reply-To: <147034@nixpkgs.nixlore.dev>
References: <147034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147034#issuecomment-1206448341
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it https://github.com/NixOS/nixops/projects/4?

Yes, this is more up to date than the previously linked issue.


> Is there a current way to get oneself an overview of what's working in NixOps 2 master, and what isn't?

I'll have to refer to the issues and PRs. 
For the core, that's https://github.com/NixOS/nixops/issues https://github.com/NixOS/nixops/pulls


> * what the migration path from nixops 1 is (can I continue to use my existing state files?)

The documentation is still lacking in this regard, and some more work on the legacy state storage backend or other state storage code may need to be done, e.g. https://github.com/NixOS/nixops/pull/1533.

In my experience, NixOps 1 state files can be picked up by NixOps 2, but the opposite may not be true.


> * whether there are dangerous unaddressed issues (will it wipe my infrastructure?)

Unlikely, but check the issues and prs of the plugins you're using.



> * if there are key unsupported parts that nixops 1 has (Hetzner support, EC2 support, Route53 support)

The plugins that are responsible for these parts should continue to support whatever those parts used to support, and they are available.

IIRC we have two plugins for Hetzner now, one using a newer API. I have not worked on any hetzner related code.
