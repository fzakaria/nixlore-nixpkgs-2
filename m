From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ripe-atlas-sagan: init at 1.3.1
Date: Tue, 25 Jan 2022 18:42:20 +0000
Message-ID: <155267.rc792016825@nixpkgs.nixlore.dev>
In-Reply-To: <155267.rc791998828@nixpkgs.nixlore.dev>
References: <155267@nixpkgs.nixlore.dev> <155267.rc791998828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155267#discussion_r792016825
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ripe-atlas-sagan/default.nix b/pkgs/development/python-modules/ripe-atlas-sagan/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    python-dateutil
> +    pytz
> +    cryptography
> +  ];
> +
> +  checkInputs = [
> +    nose
> +  ];

From what I gather from the logs:
```
tests.test_invalid_country_code ... /build/source/ripe/atlas/sagan/ssl.py:131: UserWarning: Country names should be two characters, but the attribute is 6 characters in length.
  for ext in cert.extensions:
/build/source/ripe/atlas/sagan/ssl.py:79: UserWarning: Country names should be two characters, but the attribute is 6 characters in length.
  if cert and cert.subject:
/build/source/ripe/atlas/sagan/ssl.py:81: UserWarning: Country names should be two characters, but the attribute is 6 characters in length.
  self._parse_x509_name(cert.subject)
/build/source/ripe/atlas/sagan/ssl.py:83: UserWarning: Country names should be two characters, but the attribute is 6 characters in length.
  if cert and cert.issuer:
/build/source/ripe/atlas/sagan/ssl.py:85: UserWarning: Country names should be two characters, but the attribute is 6 characters in length.
  self._parse_x509_name(cert.issuer)
FAIL
```
