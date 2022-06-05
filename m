From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lexicon: 3.9.4 -> 3.11.2
Date: Sun, 05 Jun 2022 02:49:02 +0000
Message-ID: <176287.r995969514@nixpkgs.nixlore.dev>
In-Reply-To: <176287@nixpkgs.nixlore.dev>
References: <176287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176287#pullrequestreview-995969514
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The tests don't pass: https://github.com/NixOS/nixpkgs/pull/176287/checks?check_run_id=6740652896

Confirmed locally with `nixpkgs-review pr 176287`:

```
error: builder for '/nix/store/bkh4hjxa5babhm7zrnw475srja7yp0y2-lexicon-3.11.2.drv' failed with exit code 1;
       last 10 log lines:
       > >       with io.open(filename, mode="rb") as f:
       > E       FileNotFoundError: [Errno 2] No such file or directory: 'oci_api_key.pem'
       >
       > /nix/store/q6mxvqf6j00sl0qyy8vjsm5v1pji0gx7-python3.9-oci-2.63.0/lib/python3.9/site-packages/oci/signer.py:31: FileNotFoundError
       > =========================== short test summary info ============================
       > FAILED lexicon/tests/providers/test_oci.py::OciProviderTests::test_provider_when_calling_create_record_for_A_with_valid_name_and_content
       > FAILED lexicon/tests/providers/test_oci.py::OciProviderTests::test_provider_when_calling_list_records_after_setting_ttl
       > FAILED lexicon/tests/providers/test_oci.py::OciProviderTests::test_provider_when_calling_create_record_for_TXT_with_fqdn_name_and_content
       > FAILED lexicon/tests/providers/test_oci.py::OciProviderTests::test_provider_when_calling_list_records_with_fqdn_name_filter_should_return_record
       > =========== 4 failed, 2019 passed, 217 skipped in 129.41s (0:02:09) ============
       For full logs, run 'nix log /nix/store/bkh4hjxa5babhm7zrnw475srja7yp0y2-lexicon-3.11.2.drv'.
error: 1 dependencies of derivation '/nix/store/m7gaizpmxqf5mhmd8fv8zshyqx28ki52-review-shell.drv' failed to build
```
