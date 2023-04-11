From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add packaging README regarding release versioning
Date: Tue, 11 Apr 2023 06:53:39 +0000
Message-ID: <224483.rc1162373899@nixpkgs.nixlore.dev>
In-Reply-To: <224483.rc1159767951@nixpkgs.nixlore.dev>
References: <224483@nixpkgs.nixlore.dev> <224483.rc1159767951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224483#discussion_r1162373899
X-GitHub-Login: yajo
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

So, do you mean that the new plan would be this?
- NixOS 23.05:
  - Released with k3s 1.26
  - Gets k3s 1.27 and 1.28 when they're published.
- NixOS 22.11:
  - Has only k3s 1.24-1.25
  - **Will keep getting patches for 1.24.x and 1.25.x for the whole lifecycle of NixOS 23.05**. (Pay attention here because I don't think this will be true).

That last bold point is the pain point for me. According to https://endoflife.date/nixos, NixOS 22.11 will EOL on 2023-06-30. So NixOS will go EOL before k3s 1.25 goes EOL. 

So, does that mean that by the time I can upgrade the cluster to 1.26 (if Rancher takes more than NixOS to upgrade support) I won't have an upgrade path? 😵
