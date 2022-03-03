From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix qemu.ga including qemu in it's closure
Date: Thu, 03 Mar 2022 21:36:39 +0000
Message-ID: <162473.c1058517696@nixpkgs.nixlore.dev>
In-Reply-To: <162473@nixpkgs.nixlore.dev>
References: <162473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162473#issuecomment-1058517696
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked into why it needs this, and it [looks like](https://git.qemu.org/?p=qemu.git;a=blob;f=util/oslib-posix.c;h=f2be7321c59f707d9364b410797ebd3efb754969;hb=HEAD#l435) it's just a fallback, and it wouldn't work anyway because it assumes the ga in is the bindir. So I think it's fine to just nuke the references like this.
