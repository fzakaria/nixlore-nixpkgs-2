From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottom-rs: init at unstable-2021-04-27
Date: Tue, 11 May 2021 11:59:52 +0000
Message-ID: <120937.c838348446@nixpkgs.nixlore.dev>
In-Reply-To: <120937@nixpkgs.nixlore.dev>
References: <120937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120937#issuecomment-838348446
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do you have any clue why this would be happening?
> 
> Do you use the latest rust which is in master? It changed the hashes of a lot of vendor directories.
> 
> Work on ofborg and locally, so merging.

@SuperSandro2000 As discussed above, build failures occur due to hash mismatches even if nothing has changed. I can run `nixpkgs-review` on this PR twice, and it will generate a different hash every single time. As the author of this PR stated, this fails to compile on their system as well. I think we should not merge packages which undeterministically fail to compile on multiple systems to master.

Different PR for the same application seems to have the same issue: https://github.com/NixOS/nixpkgs/pull/121446#issuecomment-830716030

Also, the commits you have added do not seem to be following nixpkgs guidelines?
