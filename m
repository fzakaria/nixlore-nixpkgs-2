From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: Specify connection parameters for configuration validation
Date: Tue, 19 Sep 2023 14:29:07 +0000
Message-ID: <256090.c1725758825@nixpkgs.nixlore.dev>
In-Reply-To: <256090@nixpkgs.nixlore.dev>
References: <256090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256090#issuecomment-1725758825
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After noticing the `validationPackage` thing, I finally think that it's now in a state to discuss (or even merge). Sorry for the noise.


Only thing I'm unhappy with is the fact that we now create a config from `cfg.settings` and only then merge the `extraConfig` in a separate `runCommand`: https://github.com/NixOS/nixpkgs/pull/256090/files#diff-909cff3303f72af4beab9cc703252041321d4df4d5fe94729505a35165787fa4R30

It would be great if we could make `Match` rules expressible with the generation from `cfg.settings` (making `extraConfig` obsolete), but that is probably out of scope for this PR.
