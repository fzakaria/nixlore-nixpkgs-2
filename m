From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login and sudo failures possibly due to pam_ccreds issue
Date: Mon, 23 Nov 2020 00:45:28 +0000
Message-ID: <95017.c731878018@nixpkgs.nixlore.dev>
In-Reply-To: <95017@nixpkgs.nixlore.dev>
References: <95017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95017#issuecomment-731878018
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I'm settling with just removing all `krb5` mentions from `pam.nix` entirely. My sole use case for Kerberos is NFS encryption, logging in to the system should not consult Kerberos. I think NixOS assumes if you enable anything with Kerberos you want to use it for login as well. Whether that's the correct assumption, I don't know, I'm certainly not a Kerberos or PAM expert (not even close), and maybe my setup is pretty unique.

Given that, [in my nixpkgs fork I've added a `pamIntegration` option](https://github.com/NixOS/nixpkgs/compare/master...austinbutler:pam-krb-fix) to krb5, and this seems to work. Not sure whether this would warrant a PR or not...
```nix
let
  # https://github.com/NixOS/nixpkgs/issues/95017
  krbPamFix = (builtins.fetchTarball {
    url =
      "https://github.com/austinbutler/nixpkgs/archive/35b5964d4f87d487a757400c4648e670a4000d36.tar.gz";
    sha256 = "0yb4vdyjlp4q0qahma793f7a8wx4hvryb52qb42q24b0f94kq9zh";
  });
in {
  disabledModules = [ "config/krb5/default.nix" "security/pam.nix" ];
  imports = [
    ./hardware-configuration.nix
    <home-manager/nixos>
    "${krbPamFix}/nixos/modules/security/pam.nix"
    "${krbPamFix}/nixos/modules/config/krb5/default.nix"
  ];

  krb5.enable = true;
  krb5.pamIntegration = false;
  # Rest of config...
}
```
With `krb5.enable = true` and `krb5.pamIntegration = true` (or just omitting `krb5.pamIntegration`):
```
❯ rg krb5 /etc/pam.d/login
6:account sufficient /nix/store/06llkrpj4fjv1qwy0q0ja4wdixd8mg3l-pam-krb5-4.9/lib/security/pam_krb5.so
33:auth [default=ignore success=1 service_err=reset] /nix/store/06llkrpj4fjv1qwy0q0ja4wdixd8mg3l-pam-krb5-4.9/lib/security/pam_krb5.so use_first_pass
45:password sufficient /nix/store/06llkrpj4fjv1qwy0q0ja4wdixd8mg3l-pam-krb5-4.9/lib/security/pam_krb5.so use_first_pass
59:session optional /nix/store/06llkrpj4fjv1qwy0q0ja4wdixd8mg3l-pam-krb5-4.9/lib/security/pam_krb5.so
```
With `krb5.enable = true` and `krb5.pamIntegration = false`:
```
❯ rg krb5 /etc/pam.d/login
```
This doesn't address the apparent `pam_ccreds` issue, though. @volhovm guessing for you `krb5` is actually used for login/sudo, not just NFS?
