From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/synapse: doc: suggest LoadCredential before nixops/sops
Date: Tue, 10 Oct 2023 13:31:31 +0000
Message-ID: <260212.c1755436284@nixpkgs.nixlore.dev>
In-Reply-To: <260212@nixpkgs.nixlore.dev>
References: <260212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260212#issuecomment-1755436284
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't we have a section in the NixOS manual that explains how to deal with secrets? (cc @NixOS/documentation-team )

I'm pretty sure that this is by far not the only module where you have an issue like this and I think it's far better to have a central place where (1) the general issue is described (i.e. why that shouldn't be in the Nix store) and (2) how to deal with it (i.e. "deployment" tooling such as sops-nix/agenix) and mechanisms for services (i.e. LoadCredential, SuppplementaryGroups etc.). Then, all modules could just reference this section of the manual and we don't need to duplicate this information everywhere (and risking that it is incomplete - as demonstrated by @martinetd in this case).

If such a section exists, we should just link it here and remove the rest. Otherwise, I'd accept this patch as temporary improvement, but I'd really appreciate it if the docs team could add that to their backlog if possible :)
