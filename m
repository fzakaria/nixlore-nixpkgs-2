From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add packaging README regarding release versioning
Date: Fri, 14 Apr 2023 07:16:05 +0000
Message-ID: <224483.rc1166388432@nixpkgs.nixlore.dev>
In-Reply-To: <224483.rc1159767951@nixpkgs.nixlore.dev>
References: <224483@nixpkgs.nixlore.dev> <224483.rc1159767951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224483#discussion_r1166388432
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

I understand what you're saying, @yajo, and I think it's sorta a real concern, but I don't think NixOS actually wants to support it.

The observation, if I understand it correctly, is that the following points conflict:

1. Old unsupported NixOS releases will not receive updates (naturally)
2. K8s requires you to update to the latest patch release before doing a major release
3. Therefore, updating from an unsupported NixOS release to a newer one will be unsupported if there are any k8s patch releases

That seems true, but I also think that you can only encounter that issue if you're running an unsupported NixOS release. It seems totally expected that an unsupported NixOS release isn't supported, which I think sums up the issue there.

Said another way, having a "correct" path to upgrade is a moving target, and while the plan described in this document makes it so we hit that target while NixOS releases are still supported, upstream changes may make it so we no longer meet that target.

In your example, if you updated to NixOS 23.05 / k3s 1.26 before 22.11 went out of support, you would remain in a supported configuration by NixOS and k3s/k8s the whole time.
I think that's totally fine. Stay on supported NixOS releases, and things can work, stay on an unsupported release, and you're now in an unsupported path (that still probably works! it was supported in the past!).

Which brings us to the other point you're discussing - Rancher.
It seems like Rancher's support matrix lags behind quite a bit.

I think the actionable thing you're requesting here is to update the policy from "NixOS's supported releases attempt to have the latest k3s release when it is cut, ensuring it is supported for the NixOS release lifecycle" to "NixOS's supported releases have the latest k3s release _and_ a k3s release supported by Rancher".

I think if we change to that statement, the rest naturally falls out of that correctly.

That said, I personally don't want to support older k3s versions. I don't use Rancher, and their support matrix and updates seem to be at a pace which doesn't really align that well with NixOS's release lifecycle, so I'm wary it's not a great fit.

Is there some factor that makes tying our supported versions to rancher's slower support matrix compelling?
Do I understand the issue you're seeing here correctly?
