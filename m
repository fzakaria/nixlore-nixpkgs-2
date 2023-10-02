From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.py-serializable: 0.12.0 -> 0.13.0
Date: Mon, 02 Oct 2023 10:36:23 +0000
Message-ID: <258534.c1742778573@nixpkgs.nixlore.dev>
In-Reply-To: <258534@nixpkgs.nixlore.dev>
References: <258534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258534#issuecomment-1742778573
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 258534` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- pip-audit
- pip-audit.dist
- python310Packages.cyclonedx-python-lib
- python310Packages.cyclonedx-python-lib.dist
- python311Packages.cyclonedx-python-lib
- python311Packages.cyclonedx-python-lib.dist

  6 packages built:

- checkov
- checkov.dist
- python310Packages.py-serializable
- python310Packages.py-serializable.dist
- python311Packages.py-serializable
- python311Packages.py-serializable.dist

cyclonedx-python-lib has the following errors.
```
=================================== FAILURES ===================================
_______________ TestOutputXml.test_bom_external_references_v1_0 ________________

self = <tests.test_output_xml.TestOutputXml testMethod=test_bom_external_references_v1_0>

    def test_bom_external_references_v1_0(self) -> None:
>       self._validate_xml_bom(
            bom=get_bom_with_external_references(), schema_version=SchemaVersion.V1_0,
            fixture='bom_empty.xml'
        )

tests/test_output_xml.py:82: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
tests/test_output_xml.py:535: in _validate_xml_bom
    self.assertValidAgainstSchema(bom_xml=output_as_string, schema_version=schema_version)
tests/base.py:117: in assertValidAgainstSchema
    self.assertTrue(schema_validates, f'Failed to validate Generated SBOM against XSD Schema:'
E   AssertionError: False is not true : Failed to validate Generated SBOM against XSD Schema:<?xml version="1.0" encoding="UTF-8"?><ns0:bom xmlns:ns0="http://cyclonedx.>
----------------------------- Captured stdout call -----------------------------
<string>:1:0:ERROR:SCHEMASV:SCHEMAV_CVC_COMPLEX_TYPE_3_2_2: Element '{http://cyclonedx.org/schema/bom/1.0}bom', attribute '{http://cyclonedx.org/schema/bom/1.0}version'>

```
