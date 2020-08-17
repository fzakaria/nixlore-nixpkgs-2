From: "meck" <meck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Mon, 17 Aug 2020 11:25:12 +0000
Message-ID: <92106.c674824636@nixpkgs.nixlore.dev>
In-Reply-To: <92106@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#issuecomment-674824636
X-GitHub-Login: meck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ju1m This one did bite me a bit, Using a machine with a static IP i coulden't get DNS for transmission to work, had to add `resolv.conf` to the filesystem:
`systemd.services.transmission.serviceConfig.BindReadOnlyPaths = [ "-/etc/resolv.conf" ]`
I don't know if it should be added to the service?
