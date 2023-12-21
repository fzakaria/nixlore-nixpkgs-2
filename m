From: "joranvar" <joranvar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evil-WinRM OpenSSL: initialization error
Date: Thu, 21 Dec 2023 08:17:16 +0000
Message-ID: <255276.c1865838291@nixpkgs.nixlore.dev>
In-Reply-To: <255276@nixpkgs.nixlore.dev>
References: <255276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255276#issuecomment-1865838291
X-GitHub-Login: joranvar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround found.  Create a file with the following contents (which enables automatically loading the legacy provider):
```
openssl_conf = openssl_init

[openssl_init]
providers = provider_sect

[provider_sect]
default = default_sect
legacy = legacy_sect

[default_sect]
activate = 1

[legacy_sect]
activate = 1
```

Now call evil-winrm with OPENSSL_CONF set to the name of the file just created, and the md4 hash can be used.
