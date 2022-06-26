From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix replaceStdenv evaluation: avoid infinite recursion
Date: Sun, 26 Jun 2022 19:10:06 +0000
Message-ID: <144747.c1166619129@nixpkgs.nixlore.dev>
In-Reply-To: <144747@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747#issuecomment-1166619129
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I cannot reproduce, can you post a (minimal) example?

Here is an example called `replaceStdenv.nix`:
````nix
import ./. {
  config = {
    replaceStdenv = { pkgs }: let
      # Bootstrap a new stdenv that includes our nss_sss in glibc
      glibc = pkgs.glibc.overrideDerivation (old: {
        postInstall = old.postInstall + ''
          ln -s ${pkgs.nss_sss}/lib/*.so.* $out/lib
        '';
      });
      binutils = pkgs.binutils.override {
        libc = glibc;
      };
      gcc = pkgs.gcc.override {
        bintools = binutils;
        libc = glibc;
      };
    in
     builtins.trace "Enabling Custom Stdenv" pkgs.stdenv.override {
      cc = gcc;
      overrides = self: super: {
        inherit glibc binutils gcc;
      };
      allowedRequisites = pkgs.stdenv.allowedRequisites ++
        [ glibc.out glibc.dev glibc.bin binutils pkgs.nss_sss ];
    };
  };
  overlays = [
    (final: prev: {
      nss_sss = prev.callPackage (
        { stdenv
        , fetchurl
        , pkgconfig
        , glibc, pam, openldap, kerberos, dnsutils, cyrus_sasl, nss
        , popt, talloc, tdb, tevent, ldb, ding-libs, pcre, c-ares
        , glib, dbus
      }:

      let
        version = "1.16.5";
      in

      stdenv.mkDerivation rec {
        name = "sssd-nss-client-${version}";

        src = fetchurl {
          url = "https://fedorahosted.org/released/sssd/sssd-${version}.tar.gz";
          sha256 = "0ngr7cgimyjc6flqkm7psxagp1m4jlzpqkn28pliifbmdg6i5ckb";
        };

        # libnss_sss.so does not in fact use any of these -- they're just needed for configure
        nativeBuildInputs = [ pkgconfig
          pam openldap kerberos dnsutils cyrus_sasl nss
          popt talloc tdb tevent ldb ding-libs pcre c-ares
          glib dbus
        ];

        configureFlags = [
            # connect and use to system sssd:
            "--localstatedir=/var"
            "--sysconfdir=/etc"
            "--with-os=redhat"

            "--with-nscd=${glibc.bin}/sbin/nscd"
            "--with-ldb-lib-dir=$(out)/modules/ldb"
            "--disable-cifs-idmap-plugin"
            "--without-autofs"
            "--without-kcm"
            "--without-libnl"
            "--without-libwbclient"
            "--without-manpages"
            "--without-nfsv4-idmapd-plugin"
            "--without-python2-bindings"
            "--without-python3-bindings"
            "--without-samba"
            "--without-secrets"
            "--without-selinux"
            "--without-semanage"
            "--without-ssh"
            "--without-sudo"
          ];

          enableParallelBuilding = true;

          buildFlags = [ "libnss_sss.la" ];
          installTargets = [ "install-nsslibLTLIBRARIES" ];

        }      ) {};
    })
  ];
}
````

And try with
`nix-build ./replaceStdenv.nix -A zlib`
on top of either master or the PR
