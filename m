From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ssm-agent
Date: Fri, 22 Mar 2024 16:05:50 +0000
Message-ID: <221717.c2015418966@nixpkgs.nixlore.dev>
In-Reply-To: <221717@nixpkgs.nixlore.dev>
References: <221717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221717#issuecomment-2015418966
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the issue.  It's the fact that this override is in the NixOS module which means `ssm-agent` being built by hydra doesn't mean it built on the nixos image and the other way around:

https://github.com/NixOS/nixpkgs/blob/394f64da4881ee6ffdd1c75d4bbda4051d0143fe/nixos/modules/services/misc/amazon-ssm-agent.nix#L35
