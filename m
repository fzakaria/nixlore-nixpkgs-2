From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: breitbandmessung runtime error due to unsupported OS
Date: Wed, 20 Apr 2022 11:04:19 +0000
Message-ID: <166132.c1103804779@nixpkgs.nixlore.dev>
In-Reply-To: <166132@nixpkgs.nixlore.dev>
References: <166132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166132#issuecomment-1103804779
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry for the delay, but I did't have much free time lately.

I could bisect the issue back to bae181d3f0f453d9a23cf5e899c2cb0f96e91fef, which adds the `/etc/lsb-release` file to NixOS. Digging into the node module used to handle the OS detection (`bizzby-lsb-release`) reveals that in fact this file is preferred over the `lsb_release` binary, which renders the fake data workaround ineffective.

I will open a PR soon to fix this.
