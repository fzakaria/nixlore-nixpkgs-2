From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.18.8 -> 1.19.1
Date: Thu, 10 Sep 2020 16:32:21 +0000
Message-ID: <96446.c690463157@nixpkgs.nixlore.dev>
In-Reply-To: <96446@nixpkgs.nixlore.dev>
References: <96446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96446#issuecomment-690463157
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that doesn't sound quite right to me. As I understand it, we will _break_ certificates that have been relying on CN instead of SANs for the host name (because of the go 1.15 bump, not this PR specifically.) Whether or not that causes a lot of cluster breakage (it probably does?) depends on the specifics of the cluster setup, but I think that's what the heads-up should be.

@johanot Can you clarify this - did I misunderstand the issue? If we can't get more specific -- and I haven't thought about it yet -- maybe something generic like:

> kubernetes has been upgraded to 1.19.x _and_ the version of go used to build it has been bumped to 1.15. This may have consequences for your existing clusters and their certificates. Please consider the release notes for kubernetes 1.19 carefully before upgrading.

And a link to https://github.com/kubernetes/kubernetes/blob/master/CHANGELOG/CHANGELOG-1.19.md#changes-by-kind-1 I guess.

The phrasing from the release notes that worries me is this:

> Kubernetes is now built with golang 1.15.0-rc.1.
> The deprecated, legacy behavior of treating the CommonName field on X.509 serving certificates as a host name when no Subject Alternative Names are present is now disabled by default. It can be temporarily re-enabled by adding the value x509ignoreCN=0 to the GODEBUG environment variable. (#93264, @justaugustus) [SIG API Machinery, Auth, CLI, Cloud Provider, Cluster Lifecycle, Instrumentation, Network, Node, Release, Scalability, Storage and Testing]
