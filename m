From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: (Initial) Generation of multiple certs can be triggered concurrently, causing high system load
Date: Wed, 17 May 2023 22:29:29 +0000
Message-ID: <232505.c1552167561@nixpkgs.nixlore.dev>
In-Reply-To: <232505@nixpkgs.nixlore.dev>
References: <232505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232505#issuecomment-1552167561
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dread seeing the ACME module grow even more bespoke complexity of this kind if at all avoidable. Would it be possible to avoid the negative effects here in a different way by using the [systemd resource control settings](https://www.freedesktop.org/software/systemd/man/systemd.resource-control.html) to limit the CPU weight and/or quota assigned to the certificate generation so that they will yield CPU to other processes on the system without being manually serialized?
