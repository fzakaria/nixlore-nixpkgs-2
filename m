From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make services with DynamicUser depend on nscd
Date: Tue, 08 Dec 2020 09:02:52 +0000
Message-ID: <105354.c740485330@nixpkgs.nixlore.dev>
In-Reply-To: <105354@nixpkgs.nixlore.dev>
References: <105354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105354#issuecomment-740485330
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien I think your solution fixes services that directly depend on their own dynamic user. However it seems that we also need the same users for other services i.e. the firewall service: https://github.com/NixOS/nixpkgs/issues/106127
I created https://github.com/NixOS/nixpkgs/pull/106336 as an alternative. I have not checked yet if it actually would fix the firewall uid issue.
