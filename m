From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pam: Verify /etc/pam.d/* file contents
Date: Tue, 23 Nov 2021 22:05:36 +0000
Message-ID: <146467.rc755537471@nixpkgs.nixlore.dev>
In-Reply-To: <146467.patch.595543a3149b@nixpkgs.nixlore.dev>
References: <146467@nixpkgs.nixlore.dev> <146467.patch.595543a3149b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146467#discussion_r755537471
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pam/test_chfn.py b/nixos/tests/pam/test_chfn.py
> @@ -0,0 +1,24 @@
> +expected_lines = {
> +    "account required pam_unix.so",
> +    "account sufficient /nix/store/wba7p4ks843gb8178vwi17vq11ngilfb-pam-krb5-4.10/lib/security/pam_krb5.so",

this will change once the derivation changes

you'd need to dynamically get the path of the derivation and then put it in here

```
testScript = builtins.replaceStrings [ "@@pam@@" ] [ pkgs.pam ] (builtins.readFile ./test_chfn.py)
```
