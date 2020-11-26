From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Thu, 26 Nov 2020 12:46:54 +0000
Message-ID: <89572.c734279004@nixpkgs.nixlore.dev>
In-Reply-To: <89572@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#issuecomment-734279004
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 
> 
> I think it does. `server-{cert,key}-file` and `control-{cert,key}-file` options are set by default, and with `localControlSocketPath` set, they are used to create the files in the `preStart`. `unbound-control` then reads the configuration file and uses those files to authenticate itself to unbound.

Oh, only now saw this comment here.

We are still enabling socket based auth and TLS auth in the test in that case. It might be using either of them. We should make that explicit.
