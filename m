From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib: add /usr to pathsNeededForBoot
Date: Sun, 21 Nov 2021 01:02:33 +0000
Message-ID: <146142.c974735181@nixpkgs.nixlore.dev>
In-Reply-To: <146142@nixpkgs.nixlore.dev>
References: <146142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146142#issuecomment-974735181
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli well, it would. Yet, adding a path to the defaults of `neededForBoot` also means its inclusion in the `initrd` image, I suppose. Now, in NixOS, by default there's only a single link there, but some user might have placed more files there. Upgrading and not knowing of this change could result in a larger `initrd` for that user.
