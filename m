From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: curl unable to establish ssl connections since update to 21.11
Date: Tue, 07 Dec 2021 01:54:09 +0000
Message-ID: <148686.c987495091@nixpkgs.nixlore.dev>
In-Reply-To: <148686@nixpkgs.nixlore.dev>
References: <148686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148686#issuecomment-987495091
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at this a little more, and I believe in my case the reason for curl reporting "unable to get local issuer certificate" is due to the incomplete certificate chain presented by the remote server. Browsers and OS-level cert management tools may cache or are able to look up intermediate certs, but not with curl. It is best practice for the servers to provide the full chain, so it may be worth contacting OpenDNS and Webtoons to correct the issue.

`curl.se` should be configured correctly. If you experience an issue with that domain, you should verify that your DNS is not hijacked and that curl can find the certificate bundle. On NixOS, verify `/etc/ssl/certs/ca-bundle.crt` exists and try `CURL_CA_BUNDLE=/etc/ssl/certs/ca-bundle.crt curl -v 'curl https://curl.se'`. If that path does not exist, try adding `cacert` to `systemPackages`.
