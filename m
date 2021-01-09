From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/boot: Specify the type for tmpfs mounts
Date: Sat, 09 Jan 2021 16:14:20 +0000
Message-ID: <108860.c757328819@nixpkgs.nixlore.dev>
In-Reply-To: <108860@nixpkgs.nixlore.dev>
References: <108860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108860#issuecomment-757328819
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir FWIW without this change, a system rebuild succeeds because the tmpfs mount doesn't get cleaned up, but a reboot would fail. NixOS Tests can't really be used to test this afaict because they have their own implementation of tmpOnTmpfs inside nixos/modules/qemu-vm.
