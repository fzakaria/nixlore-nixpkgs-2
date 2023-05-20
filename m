From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add packaging README regarding release versioning
Date: Sat, 20 May 2023 00:50:51 +0000
Message-ID: <224483.rc1199512620@nixpkgs.nixlore.dev>
In-Reply-To: <224483.rc1159767951@nixpkgs.nixlore.dev>
References: <224483@nixpkgs.nixlore.dev> <224483.rc1159767951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224483#discussion_r1199512620
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/README.md b/pkgs/applications/networking/cluster/k3s/README.md
> @@ -0,0 +1,73 @@
> [...]
> +
> +(Note: the above graph will render if you view this markdown on GitHub, or when using [mermaid](https://mermaid.js.org/))
> +
> +In this scenario even though k3s 1.24 is still technically supported when the NixOS 23.05
> +release is cut, since it goes EOL before the NixOS 23.11 release is made, we would
> +not want to include it. Similarly, k3s 1.25 would go EOL before NixOS 23.11.
> +
> +As such, we should only include k3s 1.26 in the 23.05 release.

Apologies for the slow response!

I guess I don't really know the best thing to do here. I agree that other apps/operators can lag behind some amount, which can make it more difficult to upgrade promptly.

Basically, I think the options we have on the NixOS side are:

1. For each release, maintain the maximum number of versions of k3s that will be supported throughout the whole release
2. For each release, maintain the minimum number that will allow a safe upgrade path
3. For each release, maintain all k3s versions that were supported when the release was cut, even if they may go EOL during it.

I'm arguing for 2 because it's less maintenance work, and because in practice I haven't run into the issues you speak of. Everything I use has worked "fine" when upgrading, even if I upgrade before they announce official support or such. The k8s project's backwards compatibility story means that's supposed to typically be the case.

I believe you're arguing for 3, right?
