From: "randomnetcat" <randomnetcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "kvm version too old" when building disk image for aarch64
Date: Sat, 18 Dec 2021 18:17:30 +0000
Message-ID: <151157.c997245753@nixpkgs.nixlore.dev>
In-Reply-To: <151157@nixpkgs.nixlore.dev>
References: <151157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151157#issuecomment-997245753
X-GitHub-Login: randomnetcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your listed system is x86_64-linux

Yes, yes it is. :facepalm:. I do have an aarch64 remote builder, but I haven't yet tried to setup kvm on it (and I'm not even sure that it'd be possible since it's on a cloud provider). It's not declared with the kvm feature, but the listed system has `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];`, so anything requiring kvm has been running on the listed system under binfmt. I'm very sorry for not realizing that this is obviously relevant, but I guess that's a testament to how seamless using binfmt for nix builds is :P.
