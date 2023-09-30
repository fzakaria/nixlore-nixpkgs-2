From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: fork from nixos/gitea (split)
Date: Sat, 30 Sep 2023 17:15:54 +0000
Message-ID: <248310.c1741817292@nixpkgs.nixlore.dev>
In-Reply-To: <248310@nixpkgs.nixlore.dev>
References: <248310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248310#issuecomment-1741817292
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO this is a breaking change or at least important-enough module addition that it should provide corresponding release notes entries.
Those currently running forgejo in NixOS stable are very likely to do this via customising `services.gitea.package` right now. If they should move to the dedicated forgejo module, they
1. need to be aware of it existing now; and
2. need to **manually** migrate certain state directories to a new name and permissions (which ones?)

I do understand the concern of forgejo becoming incompatible (enough) at some future point mandating a dedicated module. With the software being well compatible still, that could even be a good reason to do this now.
But requiring a **manual intervention** for today's forgejo users just for the sake of *potential & future* incompatibilites that might require manual interventions, is an interesting approach. This shifts the need for manual intervention to a stage where we don't even now whether this could save *only potential* future efforts, and thus IMHO wrongly preemptive.

If the forgejo-with-gitea-module to forgejo-with-forgejo-moduel was either automatic or at least trivially smooth, I'd be more welcoming of this module fork though.
