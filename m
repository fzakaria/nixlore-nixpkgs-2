From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: `tls.loader` add acme support, add secrets option
Date: Mon, 08 May 2023 10:48:58 +0000
Message-ID: <230120.r1416535321@nixpkgs.nixlore.dev>
In-Reply-To: <230120@nixpkgs.nixlore.dev>
References: <230120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230120#pullrequestreview-1416535321
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ignoring the fact, that imho there could be more automatic code generation for the config, the big merge blocker, to me at least, is the lack of secrets handling.
I think this is the biggest challenge to implementing ACME certificate loading for this module. The proposed environment thingy could also be useful beyond just acme, e.g. when it comes to LDAP credentials, especially since this could also be used for the plain `config`.

While secret handling would be useful anyways, I'm not sure if a good `security.acme` integration wouldn't provide better usability (good stand in NixOS) to users (e.g. lego has way more support DNS providers compared to maddy).

Oh, and of course the suspected problem (just from reading the docs as I don't use maddy myself) with the certificate not being referenced anywhere also still stands.
