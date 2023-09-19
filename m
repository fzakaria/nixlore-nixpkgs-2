From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: Specify connection parameters for configuration validation
Date: Tue, 19 Sep 2023 13:46:15 +0000
Message-ID: <256090.c1725614104@nixpkgs.nixlore.dev>
In-Reply-To: <256090@nixpkgs.nixlore.dev>
References: <256090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256090#issuecomment-1725614104
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, to summarize: This PR is fine as is, but could be improved by two things:

The first thing are the remaining `Match` criterias. I've just tested *all* criterias and apparently it's only `LocalAddress` and `LocalPort` that are sensitive in the check. All other values are also highly dynamic (user, remote address and so on), so I could imagine (but I did **not** verify this with upstream source code) that they are actually treated differently.

I'll update the test case (i.e., add a "large" `extraConfig` section) and force-push it in a minute, feedback on whether this suffices is highly desired.


The other thing to optimize is parallelization/off-loading the validation into a separate derivation. I'll check it out and report back.
