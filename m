From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests: follow-up to the closure reduction PR
Date: Sat, 24 Oct 2020 21:18:09 +0000
Message-ID: <101598.rc511515422@nixpkgs.nixlore.dev>
In-Reply-To: <101598.patch.73635b859d75@nixpkgs.nixlore.dev>
References: <101598@nixpkgs.nixlore.dev> <101598.patch.73635b859d75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101598#discussion_r511515422
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -229,20 +255,20 @@ rec {
>          unset xchg
>  
>          export tests='${testScript}'
> -        ${testDriver}/bin/nixos-test-driver ${vm.config.system.build.vm}/bin/run-*-vm
> +        ${mkTestDriver qemu}/bin/nixos-test-driver --keep-vm-state ${vm.config.system.build.vm}/bin/run-*-vm

:+1:
