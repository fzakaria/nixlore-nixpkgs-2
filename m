From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.kubernetes does not allow other runtimes than docker
Date: Wed, 24 Feb 2021 15:49:27 +0000
Message-ID: <114247.c785171818@nixpkgs.nixlore.dev>
In-Reply-To: <114247@nixpkgs.nixlore.dev>
References: <114247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114247#issuecomment-785171818
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the issue! You're absolutely right. For the record, I'm working on the same right now, since we need it anyway for the kubernetes upgrade: https://github.com/NixOS/nixpkgs/pull/109275. In fact, Kubernetes is currently broken in nixos-unstable, since Docker 20.X removed dockershim. So yeah, tldr; we need this, and we'll also likely need to ship `kubernetes.enable` without docker entirely as a default, because of the official docker deprecation, as you've mentioned and linked in above.
