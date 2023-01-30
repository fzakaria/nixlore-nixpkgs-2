From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild overrides ssh ControlPath
Date: Mon, 30 Jan 2023 13:02:49 +0000
Message-ID: <168322.c1408595321@nixpkgs.nixlore.dev>
In-Reply-To: <168322@nixpkgs.nixlore.dev>
References: <168322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168322#issuecomment-1408595321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if changing the line to
> `SSHOPTS="${NIX_SSHOPTS:- -o ControlMaster=auto -o ControlPath=$tmpDir/ssh-%n -o ControlPersist=60}"`
> wouldn't be better ?

That wouldn't work when NIX_SSHOPTS does not enable ControlMaster

Would moving NIX_SSHOPTS to the end of SSHOPTS improve this?
