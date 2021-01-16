From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: check conf on build
Date: Sat, 16 Jan 2021 11:53:50 +0000
Message-ID: <109250.c761551173@nixpkgs.nixlore.dev>
In-Reply-To: <109250@nixpkgs.nixlore.dev>
References: <109250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109250#issuecomment-761551173
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with haproxy. Does it check that paths like certificates http://cbonte.github.io/haproxy-dconv/2.4/configuration.html#ca-file%20%28Bind%20options%29 exist during the configuration check ? If this is the case, the test will fail in the sandbox and there should be an option to disable checking (off by default).
Same concern for the chroot option, and probably may other that I don't know.
I had a quick look and it seems there is no "include" statement for the configuration file (which could point to outside of the store).

Disabling the check is also probably necessary if someone ever wants to cross compile a full nixos system with haproxy. 

All those concerns are theoretical, they may or may not refer to realistic use cases.
