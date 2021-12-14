From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: remove dashboard
Date: Tue, 14 Dec 2021 09:02:43 +0000
Message-ID: <150622.rc768444745@nixpkgs.nixlore.dev>
In-Reply-To: <150622.rc768434031@nixpkgs.nixlore.dev>
References: <150622@nixpkgs.nixlore.dev> <150622.rc768434031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150622#discussion_r768444745
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -65,6 +65,12 @@
> [...]
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          <literal>services.kubernetes.addons.dashboard</literal> was
> +          removed due to it being an outdated version.
> +        </para>
> +      </listitem>

In the perfect world, someone (else) could maintain the dashboard as a separate module/package. I personally haven't used the dashboard for years in my clusters.

Generally, I'd love it if the kubernetes module could be split in to smaller modules, maintained by different people with different interests in k8s. And I want to hear from people that use the dashboard provided here today? @saschagrunert do you? :)

On another node, the legacy addon-manager needs to die at some point. The Kubernetes community advises against using it. So we'll need to find a different way of "scheduling" addons soon anyway.
