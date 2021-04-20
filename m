From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: make kernel assertion lenient
Date: Tue, 20 Apr 2021 21:02:58 +0000
Message-ID: <119595.c823598804@nixpkgs.nixlore.dev>
In-Reply-To: <119595@nixpkgs.nixlore.dev>
References: <119595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119595#issuecomment-823598804
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So your length check probably just saved me from some pain - I'd completely forgotten about this and accidentally made a name that was too long. I haven't applied the patch yet, only hardcoded my kernel version locally.

It may be good to make the assertion enabled by default when the kernel version is missing, with a separate override for disabling the check? 

I hadn't considered this case - where one would want the assertion to trigger but the kernel version is not set. (I suppose overriding a kernel version value could be an easier thing to do than detection with the impure env - but these are related.)

Edit: also https://github.com/NixOS/nixpkgs/pull/97023/files if something like it ever gets merged.
