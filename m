From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ZTS: init zfs test suite nixos tests (WIP)
Date: Sun, 22 Aug 2021 05:52:00 +0000
Message-ID: <110873.rc693446624@nixpkgs.nixlore.dev>
In-Reply-To: <110873.patch.f82ce38d56a5@nixpkgs.nixlore.dev>
References: <110873@nixpkgs.nixlore.dev> <110873.patch.f82ce38d56a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110873#discussion_r693446624
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs-tests.nix b/nixos/tests/zfs-tests.nix
> @@ -0,0 +1,221 @@
> [...]
> +      # The default size of 512 MB was not enough, so bump it to be safe.
> +      # E.g. functional/pool_checkpoint/setup uses quite a bit of harddrive space.
> +      virtualisation.diskSize = 8192;
> +      # ZFS uses quite a bit of RAM.
> +      # This seems like a generous enough amount of memory.
> +      virtualisation.memorySize = 4096;
> +      # TODO(mindavi): Does it help to assign multiple cores?
> +      virtualisation.cores = 2;

I'm seeing peak utilisation of >4 cores with usual util at 1-3. I'd put this at 4 or 6.
