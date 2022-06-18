From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sat, 18 Jun 2022 18:44:41 +0000
Message-ID: <158486.c1159535334@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1159535334
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Address the above issues, except

> On the other hand, I really think that with a NixOS module singularity _must_ know to look in `/run/opengl-driver/lib` (cf. the [proof of concept](https://gist.github.com/SomeoneSerge/cf1210bf2a3eb2d7ad8adb4dac1816e3) again)

I would prefer making it another PR if nothing breaks.

Things that I implemented but decided not to put in this PR:
*   Singularity / Apptainer definition generator and definition-based image build. (A working one. It would be great if we also have a parser.)
*   `enableExternalConfigDir` NixOS option. (Still buggy since I'm not sure how to make `environment.etc` copy the `"${cfg.packageOverriden}/etc.orig/${cfg.projectName}"` to `"/etc/${cfg.projectName}"` correctly.)

@SomeoneSerge Could you help test the NixOS module against your Nvidia Singularity image build expression?
