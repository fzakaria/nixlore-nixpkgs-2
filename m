From: "Fryuni" <Fryuni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains EAP products
Date: Wed, 04 Oct 2023 14:36:23 +0000
Message-ID: <194114.c1747009250@nixpkgs.nixlore.dev>
In-Reply-To: <194114@nixpkgs.nixlore.dev>
References: <194114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194114#issuecomment-1747009250
X-GitHub-Login: Fryuni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found this issue by accident. Since the EAP updates extremely frequently and is not always available (when a new GA version is just released, there is no EAP version), I think adding them to nixpkgs would bring more problems than solutions.

This can be easily achieved with a simple override. This could be exposed as a function allowing the consumer only to pass `version` and `sha256`, but that implies that every version would work. _Almost_ every version works, but sometimes there are changes to the JRE.

I'm doing this on my configurations, if anyone wants to copy that feel free:

https://github.com/Fryuni/config-files/blob/7decca34ea4e90c030708b59406337f4345bac0c/overlay/jetbrains.nix

In that commit `pycharm-professional` is using the EAP version. The URLs in the comments are where to get the EAP version number, which can be used interchangeably with the release versions.
