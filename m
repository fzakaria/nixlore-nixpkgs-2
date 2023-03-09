From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pipewire 0.3.67 + big module cleanup
Date: Thu, 09 Mar 2023 13:17:11 +0000
Message-ID: <220332.rc1131016115@nixpkgs.nixlore.dev>
In-Reply-To: <220332.rc1131012509@nixpkgs.nixlore.dev>
References: <220332@nixpkgs.nixlore.dev> <220332.rc1131012509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220332#discussion_r1131016115
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -144,6 +144,9 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - conntrack helper autodetection has been removed from kernels 6.0 and up upstream, and an assertion was added to ensure things don't silently stop working. Migrate your configuration to assign helpers explicitly or use an older LTS kernel branch as a temporary workaround.
>  
> +- The `services.pipewire.config` options have been removed, as they have basically never worked correctly. All behavior defined by the default configuration can be overridden with drop-in files as necessary.

I'm not sure how verbose we want to be here. The drop-in files go into `/etc/pipewire/<whatever>.conf.d` and there are multiple config files, so it's hard to explain without getting into a lot of detail. Also I kinda just hope no one is using this, because it does not work the way anyone would expect.
