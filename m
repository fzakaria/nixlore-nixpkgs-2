From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: make sslCertificate and sslCertificateKey nullable
Date: Sat, 10 Apr 2021 14:39:01 +0000
Message-ID: <119039.c817146736@nixpkgs.nixlore.dev>
In-Reply-To: <119039@nixpkgs.nixlore.dev>
References: <119039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119039#issuecomment-817146736
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also instead add a `rejectSSL` option that implements this, with an assertion on the nginx version (`ssl_reject_handshake` was introduced in 1.19.4 but the current stable is 1.18.0). Then the check would be something like `hasSSL -> rejectSSL == true || (sslCertificate != null && sslCertificateKey != null)`.

It looks like this would match the internal check performed by nginx:

https://github.com/nginx/nginx/blob/eb52de83114e8d98722cd17ec8435c47956b6315/src/http/modules/ngx_http_ssl_module.c#L1366-L1374
