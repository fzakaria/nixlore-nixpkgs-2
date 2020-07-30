From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 90: graylog-3.3.2: 1 advisory [8.1]
Date: Thu, 30 Jul 2020 07:58:06 +0000
Message-ID: <94001.c666205472@nixpkgs.nixlore.dev>
In-Reply-To: <94001@nixpkgs.nixlore.dev>
References: <94001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94001#issuecomment-666205472
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: Graylog 3.3.3 has been released and contains the breaking change.
https://www.graylog.org/post/announcing-graylog-v3-3-3:

> In Graylog v3.3.3, certificates of LDAP servers connected using a secure connection (SSL or TLS) are validated against the local default keystore. Prior to v3.3.3, Graylog did not validate the certificates of LDAP servers this way even if the "Allow self-signed certificates'' option was unchecked. Depending on your local LDAP settings and the validity of the certificates used (if any), this update may introduce a breaking change that will interfere with the functionality of Graylog. To avoid this, please ensure that all certificates used are valid, their common name matches the host part of your configured LDAP server and your local keystore contains all CA/intermediate certs required for validation.

I will prepare a corresponding PR sometime later today.
