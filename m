From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grafana: false-positive warning about provisioning with secureJsonData
Date: Thu, 14 Sep 2023 09:47:10 +0000
Message-ID: <253190.c1719122599@nixpkgs.nixlore.dev>
In-Reply-To: <253190@nixpkgs.nixlore.dev>
References: <253190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253190#issuecomment-1719122599
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any precedent for acknowledging/silencing warnings in this manner?

I don't think so? The closest I can think of is acknowledging the ACME stuff, although it instead throws an error if you don't do it. 

> The value of that header in a Grafana data source is fixed, and not sensitive, yet resides in secureJsonData due to the required header value encoding scheme

Are you sure that it is not sensitive? From what I can tell, Grafana docs explicitly suggest [adding authentication and authorization](https://grafana.com/docs/mimir/latest/operators-guide/secure/authentication-and-authorization/). It is because a malicious actor can write or read other tenant's data, and that's very much not desirable (at least without explicit permission to do so) in multi-tenant systems. If you have an authentication+authorization scheme in place, then you don't even need to specify the header in Grafana; and if you don't have it, what you're doing is really insecure, and the least you can do is to protect the tenant ID.

Could it perhaps make more sense in your usecase to do single-tenant deployment instead? It seems like a better way to go if you don't have authentication and authorization set up.

(by the way, your issue report was great and I love it, so detailed!)
