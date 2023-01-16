From: "FranciscoKurpiel" <FranciscoKurpiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git can't pull from http repositories when executed on buildFHSUserEnv
Date: Mon, 16 Jan 2023 12:25:00 +0000
Message-ID: <210223.c1383979488@nixpkgs.nixlore.dev>
In-Reply-To: <210223@nixpkgs.nixlore.dev>
References: <210223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210223#issuecomment-1383979488
X-GitHub-Login: FranciscoKurpiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was aware of #66716, but was caught by the change of behavior of including the `pkgs.cacert` on a _fhs_ environment. I find this very surprising, and I'm finding very hard to see it as anything but a bug. It looks to me like this feature has quite a few sharp edges. But with your pointers I was able work around the issue in the toy example I provided:
```nix
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSUserEnv {
  name = "bazel-build";
  targetPkgs = pkgs: with pkgs; [
    cacert
    git
  ];
  profile = ''
    export SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt
    export SYSTEM_CERTIFICATE_PATH="$SSL_CERT_FILE"
    export GIT_SSL_CAINFO="$SSL_CERT_FILE"
  '';
}).env
```
With this I can start a pure FHS shell and use curl/git with TLS, and it looks hermetic to me. At a first glance it looks like the issue I was having with Bazel is also fixed, so I'm closing the issue. Thank-you very much for your time.
