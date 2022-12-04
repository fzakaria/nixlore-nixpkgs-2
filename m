From: "sysedwinistrator" <sysedwinistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes/apiserver: Aggregation layer not supported with EasyCerts PKI
Date: Sun, 04 Dec 2022 11:59:54 +0000
Message-ID: <196486.c1336394074@nixpkgs.nixlore.dev>
In-Reply-To: <196486@nixpkgs.nixlore.dev>
References: <196486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196486#issuecomment-1336394074
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easyCerts solution serves the CA using cfssl, which (AFAIK) doesn't support serving multiple root or intermediate CAs at the same time.
We could simply run a separate instance of cfssl for each CA (control plane, etcd, front-proxy). This would require refactoring the cfssl NixOS module to support multiple instances.
