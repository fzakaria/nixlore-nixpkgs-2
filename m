From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/cloud-init: fix the erroring out
Date: Wed, 02 Dec 2020 20:04:16 +0000
Message-ID: <105469.c737464341@nixpkgs.nixlore.dev>
In-Reply-To: <105469@nixpkgs.nixlore.dev>
References: <105469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105469#issuecomment-737464341
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kisik21 I actually think waiting for `multi-user.target` works by chance. I think the issue is that  cloud-init is writing sshd keys while the ssh connection is creating.
I added a statement ensuring cloud-init terminates its run before continuing.
I run it several time on my laptop and I have not been able to reproduce the issue.

Could you try on your machine as well?

@GrahamcOfBorg test cloud-init
