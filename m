From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage layers are 2x too big
Date: Fri, 09 Jun 2023 22:44:48 +0000
Message-ID: <94636.c1585210485@nixpkgs.nixlore.dev>
In-Reply-To: <94636@nixpkgs.nixlore.dev>
References: <94636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94636#issuecomment-1585210485
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think that's because of `buildEnv`. That one produces symlinks, which are then copied when creating the customization layer.

You could probably make it work somehow, but for the dockertools project, I think we should leverage parts of NixOS
 - along these lines https://github.com/NixOS/nixpkgs/pull/148456
