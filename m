From: "vroad" <vroad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage layers are 2x too big
Date: Wed, 14 Apr 2021 02:25:56 +0000
Message-ID: <94636.c819174908@nixpkgs.nixlore.dev>
In-Reply-To: <94636@nixpkgs.nixlore.dev>
References: <94636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94636#issuecomment-819174908
X-GitHub-Login: vroad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most of the "added points" you mentioned are mostly solved by buildLayeredImage (and streamLayeredImage). However there are still reasons to use buildImage, the first thing that comes to my mind is that buildLayeredImage does not support runAsRoot-like functionality.

since https://github.com/NixOS/nixpkgs/pull/116749 is now merged, if you just want to change ownership of files in the image, you can switch to buildLayeredImage (streamLayeredImage), which doesn't have this problem.
