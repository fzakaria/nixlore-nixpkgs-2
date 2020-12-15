From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-copy-id: init at 8.4p1
Date: Tue, 15 Dec 2020 14:28:13 +0000
Message-ID: <105896.rc543393275@nixpkgs.nixlore.dev>
In-Reply-To: <105896.rc542861474@nixpkgs.nixlore.dev>
References: <105896@nixpkgs.nixlore.dev> <105896.rc542861474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105896#discussion_r543393275
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6251,6 +6251,8 @@ in
>        pam = if stdenv.isLinux then pam else null;
>      };
>  
> +  ssh-copy-id = openssh.ssh_copy_id;

Oh my, I wasn't aware of this. Running `nix-env -f . -A ssh-copy-id` does indeed link the whole ssh package into my user profile.

I think I'll change this PR to split out the ssh-copy-id package instead of using multiple outputs, since nix-env would likely be here to stay for years to come.
