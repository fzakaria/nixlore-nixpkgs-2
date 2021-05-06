From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: add option execWheelOnly
Date: Thu, 06 May 2021 06:16:04 +0000
Message-ID: <121791.c833257311@nixpkgs.nixlore.dev>
In-Reply-To: <121791@nixpkgs.nixlore.dev>
References: <121791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121791#issuecomment-833257311
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rnhmjoj What's your general opinion on introducing such an option?

I'm not sure what's the motivation. I generally use sudo to either:

1. allow an unprivileged user to run some root command, on a shared system
2. run commands as root or switch group (like access-microphone, access-webcam groups) on a personal system

In the first case, this would mostly break sudo, in the second it's not much useful because my user (in the wheel group) is basically the only one that could run exploitable or unsafe code. I think it's useful only if you worry about sudo having a flaw allowing non-wheel users to bypass its access controls.
