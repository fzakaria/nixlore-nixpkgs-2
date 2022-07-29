From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Fri, 29 Jul 2022 08:24:40 +0000
Message-ID: <183072.c1199011875@nixpkgs.nixlore.dev>
In-Reply-To: <183072@nixpkgs.nixlore.dev>
References: <183072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183072#issuecomment-1199011875
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid that there's no practical point in doing the checks, even if they were for free.
- `throw` just adds to the huge unusable list that noone reads: https://hydra.nixos.org/jobset/nixpkgs/trunk#tabs-errors
  _It would be good_ after _we cleaned it up, but given how long it's been an issue..._
- `abort` would be possible, but I'm not convinced that we want to stop building *everything* in case a collision happens

EDIT: ah, maybe this `throw` will drop everything, but that's the same point like for `abort`.  Though maybe it will be OK-ish, **if** it's cheap enough.
