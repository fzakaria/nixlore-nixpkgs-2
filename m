From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE.md: Update sandboxing check
Date: Wed, 21 Jun 2023 10:46:34 +0000
Message-ID: <238575.rc1236786550@nixpkgs.nixlore.dev>
In-Reply-To: <238575.rc1235799875@nixpkgs.nixlore.dev>
References: <238575@nixpkgs.nixlore.dev> <238575.rc1235799875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238575#discussion_r1236786550
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -14,7 +14,9 @@ For new packages please briefly describe the package or provide a link to its ho
>    - [ ] aarch64-linux
>    - [ ] x86_64-darwin
>    - [ ] aarch64-darwin
> -- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
> +- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
> +  - [ ] `sandbox = relaxed`
> +  - [ ] `sandbox = true`

There's been a lot of complaints about the list of checkmarks being too long already. I really don't think it's important. If neither's checked, assume the sandbox is off on Darwin, that's the default. The checks are useful information *some*times but not often. Having people always confirm the default setting isn't worth the effort IMO. Another PR could add more options if this one's accepted.
