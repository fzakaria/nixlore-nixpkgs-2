From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pam: Verify /etc/pam.d/* file contents
Date: Tue, 23 Nov 2021 22:08:15 +0000
Message-ID: <146467.rc755538871@nixpkgs.nixlore.dev>
In-Reply-To: <146467.patch.595543a3149b@nixpkgs.nixlore.dev>
References: <146467@nixpkgs.nixlore.dev> <146467.patch.595543a3149b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146467#discussion_r755538871
X-GitHub-Login: mkg20001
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

If you want to you could add more modules and also test more configuration files to get a good coverage

such as pam.d/login, pam.d/sudo, etc and some modules from https://search.nixos.org/options?channel=21.05&from=0&size=50&sort=relevance&type=packages&query=security.pam
