From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Fri, 05 Nov 2021 14:11:52 +0000
Message-ID: <141650.rc743695543@nixpkgs.nixlore.dev>
In-Reply-To: <141650.rc742955929@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.rc742955929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r743695543
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/agate.nix b/nixos/modules/services/web-servers/agate.nix
> @@ -0,0 +1,122 @@
> [...]
> +            "--content '${cfg.contentDir}'"
> +            "--certs ${cfg.certificatesDir}"
> +            addresses
> +            (optionalString (cfg.hostnames != []) hostnames)
> +            (optionalString (cfg.language != null) "--lang '${cfg.language}'")
> +            (optionalString cfg.onlyTls_1_3 "--only-tls13")
> +            cfg.extraCommandLine
> +          ])}";

I tried script but I have no idea why it is failing
```
        script =
          let
            prefixKeyList = key: list: concatMap (v: [ key v ]) list;
            addresses = prefixKeyList "--addr" cfg.addresses;
            hostnames = prefixKeyList "--hostname" cfg.hostnames;
          in
          ''
            exec ${cfg.package}/bin/agate ${
              escapeShellArgs (
                [
                  "--content" "${cfg.contentDir}"
                  "--certs" "${cfg.certificatesDir}"
                ] ++
                addresses ++
                (optionals (cfg.hostnames != []) hostnames) ++
                (optionals (cfg.language != null) [ "--lang" cfg.language ]) ++
                (optionals cfg.onlyTls_1_3 [ "--only-tls13" ]) ++
                (optionals (cfg.extraArgs != []) cfg.extraArgs)
              )
            }
          '';
```
```
cleanup
kill machine (pid 8)
geminiserver # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/bin/python3)
(0.02 seconds)
Traceback (most recent call last):
  File "/nix/store/4q2aprlydycjgx1x7aw77x6p7lm0raqf-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1318, in <module>
    driver.run_tests()
  File "/nix/store/4q2aprlydycjgx1x7aw77x6p7lm0raqf-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1194, in run_tests
    self.test_script()
  File "/nix/store/4q2aprlydycjgx1x7aw77x6p7lm0raqf-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1190, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 1, in <module>
  File "/nix/store/4q2aprlydycjgx1x7aw77x6p7lm0raqf-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 536, in wait_for_unit
    retry(check_active)
  File "/nix/store/4q2aprlydycjgx1x7aw77x6p7lm0raqf-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 192, in retry
    if fn(False):
  File "/nix/store/4q2aprlydycjgx1x7aw77x6p7lm0raqf-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 528, in check_active
    raise Exception(
Exception: unit "agate" is inactive and there are no pending jobs
```
