From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pam: Verify /etc/pam.d/* file contents
Date: Tue, 23 Nov 2021 22:13:44 +0000
Message-ID: <146467.rc755544013@nixpkgs.nixlore.dev>
In-Reply-To: <146467.rc755538871@nixpkgs.nixlore.dev>
References: <146467@nixpkgs.nixlore.dev> <146467.rc755538871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146467#discussion_r755544013
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pam/test_chfn.py b/nixos/tests/pam/test_chfn.py
> @@ -0,0 +1,24 @@
> [...]
> +    "auth sufficient pam_unix.so   likeauth try_first_pass",
> +    "password sufficient /nix/store/wba7p4ks843gb8178vwi17vq11ngilfb-pam-krb5-4.10/lib/security/pam_krb5.so use_first_pass",
> +    "password sufficient pam_unix.so nullok sha512",
> +    "session optional /nix/store/wba7p4ks843gb8178vwi17vq11ngilfb-pam-krb5-4.10/lib/security/pam_krb5.so",
> +    "session required pam_env.so conffile=/etc/pam/environment readenv=0",
> +    "session required pam_unix.so",
> +}
> +actual_lines = set(machine.succeed("cat /etc/pam.d/chfn").splitlines())

That's the plan, as soon as I get enough feedback on this that I'm fairly certain the result can be merged without major rework.
