From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: run tests in passthru
Date: Wed, 29 Jun 2022 22:11:56 +0000
Message-ID: <178869.rc910452838@nixpkgs.nixlore.dev>
In-Reply-To: <178869.patch.47b58ff43eba@nixpkgs.nixlore.dev>
References: <178869@nixpkgs.nixlore.dev> <178869.patch.47b58ff43eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178869#discussion_r910452838
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -177,16 +182,23 @@ stdenv.mkDerivation rec {
> [...]
> +      ocaml-curly = useThisCurl ocamlPackages.curly;
> +      pycurl = useThisCurl python3.pkgs.pycurl;
> +      php-curl = useThisCurl phpExtensions.curl;
> +      # error: attribute 'override' missing
>        # Additional checking with support http3 protocol.
> -      inherit (nixosTests) nginx-http3;
> +      # nginx-http3 = useThisCurl nixosTests.nginx-http3;
> +      nginx-http3 = nixosTests.nginx-http3;

This test fails to build
```
rtturin@nixos ~ % nix build "nixpkgs#nixosTests.nginx-http3"
error: builder for '/nix/store/pqx8ch8xs9s35wnmj9rjvlg4rj4mkmkc-vm-test-run-nginx-http3.drv' failed with exit code 1;                        last 10 log lines:                                                 >     driver.run_tests()
       >   File "/nix/store/0mc2cfmb9ic9dlq6gj2lvip910ix09fp-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 146, in run_tests                                                  >     self.test_script()
       >   File "/nix/store/0mc2cfmb9ic9dlq6gj2lvip910ix09fp-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 142, in test_script                                                >     exec(self.tests, symbols, None)                              >   File "<string>", line 4, in <module>
       >   File "/nix/store/0mc2cfmb9ic9dlq6gj2lvip910ix09fp-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 598, in succeed
       >     raise Exception(
       > Exception: command `curl --verbose --http3 https://acme.test | grep 'Hello World!'` failed (exit code 1)
       > kill vlan (pid 5)                                                For full logs, run 'nix log /nix/store/pqx8ch8xs9s35wnmj9rjvlg4rj4mkmkc-vm-test-run-nginx-http3.drv'.
```
@Izorkin https://github.com/NixOS/nixpkgs/pull/169105
