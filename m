From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Tue, 24 Nov 2020 14:35:22 +0000
Message-ID: <97702.c733013334@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-733013334
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given we're slowly deprecating usage of tmpfiles in favor of `StateDirectory=` etc., I propose keeping the existing structure, and closing this.

In every distro, the level of control one has with tmpfiles compared to that of `StateDirectory=` is not comparable. On NixOS, the level of control one _could_ have with structured attributes of tmpfiles is tremendously better compared to array tmpfiles or StateDirectory. Hence I'd very much like this to get merged in an agreeable form as I'm using tmpfiles heavily and I can't imagine StateDirectory could replace my usage, while allowing me not to not duplicate what a `StateDirectory=` does in a service, disable it and replace that with an appropriate tmpfiles rule.

Perhaps if StateDirectory will become more widely adopted in the future, we could reconsider - as less tmpfiles rules will need to be rewritten with attributs.
