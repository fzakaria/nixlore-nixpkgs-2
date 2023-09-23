From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grafana: false-positive warning about provisioning with secureJsonData
Date: Sat, 23 Sep 2023 10:56:53 +0000
Message-ID: <253190.c1732281803@nixpkgs.nixlore.dev>
In-Reply-To: <253190@nixpkgs.nixlore.dev>
References: <253190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253190#issuecomment-1732281803
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the delay.

> If you have an authentication+authorization scheme in place, then you don't even need to specify the header in Grafana; and if you don't have it, what you're doing is really insecure, and the least you can do is to protect the tenant ID.

The remote_write Prometheus is running on the same host as Mimir and only exposed locally, so (absent http over unix sockets) there is no point in an authenticating reverse proxy, as any process on the same machine could just access the unauthenticated mimir port instead. The adjacent (private-)network-exposed Loki of course has a basic-auth haproxy in front of it.

> If I understand it correctly, X-Scope-OrgID causes a warning because it's defined via secureJsonData even though it shouldn't, correct?

yes, the header value is not sensitive, so there doesn't need to be a warning in this specific instance.

> Just checked on of the Grafana deployments I have lying around and apparently it's there in jsonData rather than secureJsonData. If I understand you correctly, you claim that this is not possible, in your case at least.

In "apparently it's there in jsonData", is the "it" a  `httpHeaderValueN`?
From what I can tell by reading [the relevant datasource code](https://github.com/grafana/grafana/blob/06688202595159aeb2fb21056042b67218775ef4/pkg/services/datasources/service/datasource.go#L603-L634), the contructed `httpHeaderValueN` keys are only used for lookups in `decryptedValues`, which [are derived from secureJsonData](https://github.com/grafana/grafana/blob/06688202595159aeb2fb21056042b67218775ef4/pkg/services/datasources/service/datasource.go#L603-L634).
