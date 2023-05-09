From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: singularity cannot use nvidia gpu.
Date: Tue, 09 May 2023 11:57:38 +0000
Message-ID: <230851.c1540014921@nixpkgs.nixlore.dev>
In-Reply-To: <230851@nixpkgs.nixlore.dev>
References: <230851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230851#issuecomment-1540014921
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for reporting and sorry for the trouble. I'll look at the SingularityCE documentation again. (Those configuration options has been deprecated by Apptainer.)

> I tried to handle it with override, but since it was called in callPackage, I think it is impossible to handle.
Also, I created a conf file in /usr/local/etc/singularity/ as shown in the singularity docs, but it was not read.

[`overrideAttrs`](https://nixos.org/manual/nixpkgs/stable/#sec-pkg-overrideAttrs) shold be what you are looking for. The overriden package can be assigned to `programs.singularity.package`.

(If you would like to bypass all the overriding done by the module and directly specify the package to install for some special reason, you can assign it to `programs.singularity.packageOverriden`.)
