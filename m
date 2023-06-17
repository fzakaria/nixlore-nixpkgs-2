From: "nyanotech" <nyanotech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncplay: fix client tls support
Date: Sat, 17 Jun 2023 17:35:07 +0000
Message-ID: <238076.rc1233099198@nixpkgs.nixlore.dev>
In-Reply-To: <238076.rc1233093197@nixpkgs.nixlore.dev>
References: <238076@nixpkgs.nixlore.dev> <238076.rc1233093197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238076#discussion_r1233099198
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncplay/trusted_certificates.patch b/pkgs/applications/networking/syncplay/trusted_certificates.patch
> @@ -0,0 +1,12 @@
> [...]
> +index b7cb245..be72d94 100755
> +--- a/syncplay/client.py
> ++++ b/syncplay/client.py
> +@@ -848,6 +848,7 @@ class SyncplayClient(object):
> +         self._endpoint = HostnameEndpoint(reactor, host, port)
> +         try:
> +             certs = pem.parse_file(SSL_CERT_FILE)
> ++            certs = [cert for cert in certs if type(cert) is pem.Certificate]

doesn't work here, since the bad kind is a subclass of the good kind (and imo it's cleaner to allowlist rather than exclude the bad kind specifically)
