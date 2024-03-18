From: "kbingham" <kbingham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcamera: does not build reproducibly
Date: Mon, 18 Mar 2024 16:54:44 +0000
Message-ID: <230289.c2004447939@nixpkgs.nixlore.dev>
In-Reply-To: <230289@nixpkgs.nixlore.dev>
References: <230289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230289#issuecomment-2004447939
X-GitHub-Login: kbingham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intention is to allow additional IPA modules which are *not* signed.

> However, because we throw away the key after building, this is not possible in the Nix case

It's possible - this is intentional expected behaviour. Additional modules will be loaded, and the signatures will not exist/be invalid. That tells us the module is not built as a part of libcamera. (and thus we will use it but we don't **trust** it).

Those will be loaded as an isolated process. The signing process tells us if the module is open source compatible / allowed to be run in the same process space as libcamera - or if it is external and supplied by an untrusted vendor - thus must be run through a separate process and an IPC mechanism.
