From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: EOL kernel, out of date, unstable.
Date: Wed, 05 May 2021 22:42:14 +0000
Message-ID: <121767.c833096144@nixpkgs.nixlore.dev>
In-Reply-To: <121767@nixpkgs.nixlore.dev>
References: <121767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121767#issuecomment-833096144
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i hope you have reported them upstream, so they can get fixed.

The fixes are in master, and this is why I brought up this thread.

When you specify `boot.supportedFilesystems = [ "bcachefs" ];` it pulls in Kent's 5.9.0, which hasn't had any commits in 5 months, it's on a kernel that's even older, this is what I mean by "hardcoded", I don't know if NixOS has a way for a package to "provide" a specific feature, while another one demand it, so we can get more flexibility.

It should be easy enough to provide patches for 5.9.x, 5.10.x, and 5.11.x, with the NixOS kernel on the various branches Kent has provided.

I'm new to NixOS so just struggling to understand the plumbing of a lot of this stuff.

I did eventually get my patch to compile last night, the problem was the error happened far earlier (like a good 5mins earlier) I don't know why the kernel keeps building uselessly.

@symphorien I think this would break too much stuff for people who have come to depend on this package.

I guess I should go investigate how to contribute to nixpkgs.
