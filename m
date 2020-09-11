From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to NixOS 20.09, some applications do not start when using linuxPackages_hardened, complaining about chrome-sandbox
Date: Fri, 11 Sep 2020 20:23:06 +0000
Message-ID: <97682.c691295299@nixpkgs.nixlore.dev>
In-Reply-To: <97682@nixpkgs.nixlore.dev>
References: <97682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97682#issuecomment-691295299
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I overlooked that your kernel is hardened.  In that case, if you prefer not to use `security.wrappers`, you should be able to disable the relevant access control with `boot.kernel.sysctl."kernel.unprivileged_userns_clone" = 1` (cf. <https://github.com/NixOS/nixpkgs/issues/89599#issuecomment-644532117>) as a less drastic alternative to changing the kernel.  (You also would need `security.allowUserNamespaces = true` if you don't have that already.)
