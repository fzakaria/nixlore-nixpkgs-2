From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: allow sandbox access to graphics drivers
Date: Tue, 29 Mar 2022 02:40:22 +0000
Message-ID: <165964.rc837004289@nixpkgs.nixlore.dev>
In-Reply-To: <165964@nixpkgs.nixlore.dev>
References: <165964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165964#discussion_r837004289
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/rdd-sandbox-paths.patch b/pkgs/applications/networking/browsers/firefox/rdd-sandbox-paths.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/security/sandbox/linux/broker/SandboxBrokerPolicyFactory.cpp
> ++++ b/security/sandbox/linux/broker/SandboxBrokerPolicyFactory.cpp
> +@@ -793,6 +793,8 @@ SandboxBrokerPolicyFactory::GetRDDPolicy(int aPid) {
> +   policy->AddDir(rdonly, "/usr/lib");
> +   policy->AddDir(rdonly, "/usr/lib32");
> +   policy->AddDir(rdonly, "/usr/lib64");
> ++  policy->AddDir(rdonly, "/run/opengl-driver/lib");
> ++  policy->AddDir(rdonly, "/nix/store");

I'm wondering if this somehow breaks some security assumptions/weakens this security mechanism. Then again, I don't have any better idea for fixing this.

TBH, I know barely anything about the Firefox codebase and while I think this is probably fine, I'd personally defer judgement to upstream.
