From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impacket (mssqlclient.py): SSL routines - legacy sigalg disallowed or unsupported
Date: Thu, 18 Jul 2024 15:46:14 +0000
Message-ID: <255563.c2236900638@nixpkgs.nixlore.dev>
In-Reply-To: <255563@nixpkgs.nixlore.dev>
References: <255563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255563#issuecomment-2236900638
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the impacket package support passing an OpenSSL config via an env variable?

I fixed the openssl legacy ciphers issue for evil-winrm by creating an overlay that creates a wrapper around evil-winrm which exports the openssl config with legacy ciphers enabled using the OPENSSL_CONF env variable. 

Edit: according to this post it does: https://forum.hackthebox.com/t/archetype-legacy-sigalg-error/272593/4

so we can easily fix this with an overlay
