From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut-bin: init at 3.33.1
Date: Sun, 10 Jan 2021 02:29:27 +0000
Message-ID: <108512.c757401815@nixpkgs.nixlore.dev>
In-Reply-To: <108512@nixpkgs.nixlore.dev>
References: <108512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108512#issuecomment-757401815
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for review and reply.
> I wonder; is there a reason as to not build the electron app from source?

It would be wonderful to build from source, and that's what I have tried at first (#91683).

Firstly, I personally have never succeeded in the source-build of any electron project.
They requires development dependencies to work, which means an electron node package will be downloaded and installed by the package manager. The problem is that it always want to download something at build phase as part of the "installation" of the electron package.

Secondly, the author of LosslessCut decided to bundle statically-build ffmpeg and ffprobe libreary instead of relying on the one provided by the package manager ar the environment, and the bundle will be downloaded during installation. We need to hack on the code to make it use the one downloaded by fetchurl or the one linked from the nixpkgs derivation.

It would be great to get some advice on how to build them.
