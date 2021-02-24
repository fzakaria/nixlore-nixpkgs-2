From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Wed, 24 Feb 2021 19:03:21 +0000
Message-ID: <113244.c785303797@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#issuecomment-785303797
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking at RFC-0042 you referred to above, and it's good and makes sense.

I still think the endpoint subdomain that goes together with `originBase` to make the fqdn sould be configurable.  So in the case I had `hub` enabled but defined by a different endpoint in nginx, I had to remove the nginx config `hub.${scfg.originBase}` from the module definition. A good place to define it would probably alongside `port`, `database` such as `services.sourcehut.<service>.hostName`, `origin` or similar.
