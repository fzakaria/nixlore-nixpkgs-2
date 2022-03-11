From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-browser: mark insecure
Date: Fri, 11 Mar 2022 18:50:45 +0000
Message-ID: <163674.c1065395040@nixpkgs.nixlore.dev>
In-Reply-To: <163674@nixpkgs.nixlore.dev>
References: <163674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163674#issuecomment-1065395040
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thx 4 clarify, sorry for downplaying the issue

so also `atom` would be insecure now

background
https://www.bleepingcomputer.com/news/security/russia-creates-its-own-tls-certificate-authority-to-bypass-sanctions/
https://tech.slashdot.org/story/22/03/10/1920252/russia-creates-its-own-tls-certificate-authority-to-bypass-sanctions

> for new Certificate Authorities (CA) to be trusted by web browsers, they first needed to be vetted by various companies, which can take a long time.

obviously, this process would be further delayed by CIA and friends

> The PKI structure is definitely flawed because it assumes that the CA can't be penetrated.

> Multiple implementations should have been done in all major browsers and OSes 9 years ago - mere months after the IETF published RFC7671. We shouldn't even have root certificate stores today. Public CAs, including Let's Encrypt, should be ancient history.

> Having the root certificate does not grant you access to decrypt anything encrypted with dependent certs. The best a controller of the root cert can do is issue false certificates
>
>> They will issue false certs to sniff traffic.

> they could issue certificates for themselves to perform MITM and they would look identical except that the public key wouldn't match what your server is using.

> If you have their root certificate setup on your computer, they can easily produce fake certificates for any website, and thus successfully perform a MITM attack.

MITM in Russia https://bugzilla.mozilla.org/show_bug.cgi?id=1758773

> It's possibly an attempt to prevent service interruption in case GlobalSign (current cbr.ru CA) decides to revoke the certificates, but mass email with advise to use it makes me suspicious

> As for now, such functionality is included in Yandex.Browser and Atom.
