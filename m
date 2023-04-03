From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Beat singularity-tools up to shape
Date: Mon, 03 Apr 2023 22:32:14 +0000
Message-ID: <177908.c1495071836@nixpkgs.nixlore.dev>
In-Reply-To: <177908@nixpkgs.nixlore.dev>
References: <177908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177908#issuecomment-1495071836
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see. So, in principle, we could have run everything except `${projectName} build $out ./img` outside QEMU?

It's true when it comes to the definition-based build. It won't help much, since it should be trivial in terms of resources to generate the definition file from the definition attrset.

As for the current, Apptainer-sandbox-based `buildImage`, I'm not sure if we could run the `ushare ...` lines for `runAsRoot` outside QEMU. (Update: Currently, `runAsRootScript` uses the `mount --rbind`-ed `/nix/store`, and it simply cannot just run without some kind of emulation.)
