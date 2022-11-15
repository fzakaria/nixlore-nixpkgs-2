From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add default listen port options
Date: Tue, 15 Nov 2022 02:28:54 +0000
Message-ID: <198529.c1314674846@nixpkgs.nixlore.dev>
In-Reply-To: <198529@nixpkgs.nixlore.dev>
References: <198529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198529#issuecomment-1314674846
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does this interact with other modules like acme?

The ACME HTTP challenge will of course try to reach port 80 and there is no way to indicate another port. Making this kind of configuration was possible before with listen for every vhost because ACME is only a location in the same vhost. IMHO this is a valid configuration if there is a port forwarding or reverse proxy in place and this intended. We can't save people for not knowing what they are using.
