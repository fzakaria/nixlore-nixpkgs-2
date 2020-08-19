From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/packetbeat: Add basic module for packetbeat
Date: Wed, 19 Aug 2020 16:03:21 +0000
Message-ID: <94862.c676516013@nixpkgs.nixlore.dev>
In-Reply-To: <94862@nixpkgs.nixlore.dev>
References: <94862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94862#issuecomment-676516013
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`oneOf [ a b c ]` is just shorthand for `either a (either b c)`. In your code you used `either (bool str (listOf str))` which doesn't make any sense, it would have to be `either bool (either str (listOf str))` instead, which I changed to `oneOf [ bool str (listOf str) ]`
