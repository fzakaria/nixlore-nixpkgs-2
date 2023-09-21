From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: fetchZip: repack option to recompress the output
Date: Thu, 21 Sep 2023 12:31:18 +0000
Message-ID: <255657.c1729473690@nixpkgs.nixlore.dev>
In-Reply-To: <255657@nixpkgs.nixlore.dev>
References: <255657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255657#issuecomment-1729473690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> apparently `unpackPhase` relies on the file extension to determine how to unpack things?

I think so. This could be changed to read magic values but that would be a bit more complex and so far file extensions seems to be good enough.

> oh and it takes about 30 minutes on my ryzen 3600 machine with 32G RAM to compress the 5.4G output down to 379M like this...

I think this is required otherwise things will break when github changes it's archiving process or we prefetch an uploaded asset which can be downloaded with fetchurl.
