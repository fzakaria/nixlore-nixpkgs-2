From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add webroots to ReadWritePaths
Date: Fri, 24 Sep 2021 11:43:14 +0000
Message-ID: <139311.c926560247@nixpkgs.nixlore.dev>
In-Reply-To: <139311@nixpkgs.nixlore.dev>
References: <139311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139311#issuecomment-926560247
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't be quite as easy as appending to the commonServiceConfig. Ideally:
- we dedupe webroots in the list, and
- we only add webroots relevant to the respective services for a given cert.

To solve the second point all you really have to do is add the webroots only in serviceConfig around line 243
