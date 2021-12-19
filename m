From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "kvm version too old" when building disk image for aarch64
Date: Sun, 19 Dec 2021 12:19:53 +0000
Message-ID: <151157.c997382827@nixpkgs.nixlore.dev>
In-Reply-To: <151157@nixpkgs.nixlore.dev>
References: <151157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151157#issuecomment-997382827
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, I see. I hadn't tried out `binfmt` myself, but did now and it's very cool indeed. I'm also able to reproduce your issue, so it's definitely because of it the build fails. However, I get the same error when building anything that relies on kvm virtualization, such as the NixOS tests. Did that use to work previously?

My guess is that it has to do with nested kvm virtualization not working / being supported. I don't know if it ever did or if it's supposed to, though. I think we can at least conclude that the error is not with `make-disk-image.nix`.
