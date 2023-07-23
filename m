From: "mdecimus" <mdecimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: init at 0.3.1
Date: Sun, 23 Jul 2023 07:13:36 +0000
Message-ID: <234672.c1646765982@nixpkgs.nixlore.dev>
In-Reply-To: <234672@nixpkgs.nixlore.dev>
References: <234672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234672#issuecomment-1646765982
X-GitHub-Login: mdecimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada  Stalwart loads three types of secrets when starting:

- TLS certificates: These are configured under the `certificate` section of the configuration file. Certificates can be embedded in the configuration file or read from an external file.
- DKIM keys: These are configured under the `signature` section of the configuration file and, just like TLS certs, they can also be embedded or read from a configuration file.
- OAuth encryption key: It is the key used to encrypt the OAuth tokens and is configured in the `oauth.key` attribute of the configuration file.

In a standard setup, both the configuration file and all external certificate/key files have a `600` chmod and are owned by `root` or the stalwart service account. In Linux, Stalwart is usually started as root in order to bind to the privileged ports and then the permissions are dropped to the stalwart user specified in the configuration file.
