From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 22 Nov 2020 21:37:24 +0000
Message-ID: <89572.c731851095@nixpkgs.nixlore.dev>
In-Reply-To: <89572@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#issuecomment-731851095
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That only tests the local unix socket not the certificate based authentication that you added in this PR.

I think it does. `server-{cert,key}-file` and `control-{cert,key}-file` options are set by default, and with `localControlSocketPath` set, they are used to create the files in the `preStart`. `unbound-control` then reads the configuration file and uses those files to authenticate itself to unbound.
