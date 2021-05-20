From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: vmnet networking needs elevated permissions on darwin
Date: Thu, 20 May 2021 15:09:58 +0000
Message-ID: <121903.c845206565@nixpkgs.nixlore.dev>
In-Reply-To: <121903@nixpkgs.nixlore.dev>
References: <121903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121903#issuecomment-845206565
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream commit is: https://gitlab.com/qemu-project/qemu/-/commit/8a74ce618b647e71ac703b5fe5dba3a2329a4d76

I believe this is an aarch64-darwin thing? I'm not sure exactly how things work there, but it looks like we sign everything with [sigtool](https://github.com/thefloweringash/sigtool) and that doesn't (yet) understand `--entitlements`. (~~I'm not sure if entitlements even work for ad-hoc signatures?~~ They do. The upstream `codesign` comand is actually adding an ad-hoc signature as well.)

Would it be a good idea, for now, to move ahead with @mroi's fix, with a TODO comment? I verified it works with `-accel hvf` on x86_64-darwin.

(I think marking qemu entirely broken on aarch64-darwin might be a bit too much. HVF is a very important mode of operation, but not the only one.)
