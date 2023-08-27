From: "bestlem" <bestlem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: The future of SDKs on Darwin
Date: Sun, 27 Aug 2023 13:04:21 +0000
Message-ID: <242666.c1694664088@nixpkgs.nixlore.dev>
In-Reply-To: <242666@nixpkgs.nixlore.dev>
References: <242666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242666#issuecomment-1694664088
X-GitHub-Login: bestlem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am used to [MacPorts](https://www.macports.org/) I am not certain that the last assumption in your original post can be done.

Macports works and can provide current builds going back to Tiger (10.4) in some cases. The limit tends to be what upstream does.

What they do is for each different version of OSX/macOS they use a different version of Xcode and Apple libraries including clang.
The downside is that you need separate builds for each OS version and probaly separate builder machines for each version ie you build for version X on a version X machine - that is probaly doable with virtual machines now, just requires a lot more compute and storage.

For most software the build instructions are the same independent of the macOS version but they can be changed so that new Apple APIs can be used on newer macOS versions.

In general this makes sense to me as each version of  macOS has a different stdenv.
