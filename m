From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pam: Verify /etc/pam.d/* file contents
Date: Thu, 18 Nov 2021 19:09:33 +0000
Message-ID: <146467.rc752547252@nixpkgs.nixlore.dev>
In-Reply-To: <146467.rc752288479@nixpkgs.nixlore.dev>
References: <146467@nixpkgs.nixlore.dev> <146467.rc752288479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146467#discussion_r752547252
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pam.nix b/nixos/tests/pam.nix
> @@ -0,0 +1,28 @@
> [...]
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("default.target")
> +
> +    machine.wait_for_file("/etc/pam.d/chfn")
> +    with open("/etc/pam.d/chfn") as file_handle:

D'oh! @jtojnar on Discord (not sure if it's the same person here) had a [great idea](https://discourse.nixos.org/t/how-to-read-a-file-in-a-nixpkgs-test/16130/2): `machine.succeed("cat /etc/pam.d/chfn")`, which makes the contents available to the Python script.

I know shell scripting quite well, so I *don't* want to use it for tests.
