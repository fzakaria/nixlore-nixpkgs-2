From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl_1_1 mark as insecure/remove before 23.05 branchoff
Date: Tue, 14 Mar 2023 21:39:45 +0000
Message-ID: <210452.c1468879309@nixpkgs.nixlore.dev>
In-Reply-To: <210452@nixpkgs.nixlore.dev>
References: <210452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210452#issuecomment-1468879309
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should work with an overlay, I think.

An overlay should work, yes, but I'd think so should `packageOverrides`... else why have the option and not requiring only overlays?

> Are you sure you want to enable the legacy provider for _everything_ that you're building though?

I mean, I think so? The only time I've run into this is due to SSL Decryption via MitM certificates, such as those used in corporate firewalls to inspect all encrypted traffic.

I'm assuming "Legacy renegotiation" probably covers more use cases than that, but AFAIK, there isn't a more granular way to configure this in OpenSSL for how these MitM proxies are implemented...

Do I want to do this? No. Do I need to? Probably...
