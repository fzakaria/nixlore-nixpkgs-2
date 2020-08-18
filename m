From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloud-init: 0.7.9 -> 20.2 (python3!)
Date: Tue, 18 Aug 2020 12:53:03 +0000
Message-ID: <95746.rc472160892@nixpkgs.nixlore.dev>
In-Reply-To: <95746.patch.831067656061@nixpkgs.nixlore.dev>
References: <95746@nixpkgs.nixlore.dev> <95746.patch.831067656061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95746#discussion_r472160892
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/cloud-init/0001-add-nixos-support.patch b/pkgs/tools/virtualization/cloud-init/0001-add-nixos-support.patch
> @@ -52,6 +73,8 @@ diff -ruN cloud-init-0.7.6.orig/cloudinit/distros/nixos.py cloud-init-0.7.6/clou
>  +        # calls from repeatly happening (when they
>  +        # should only happen say once per instance...)
>  +        self._runner = helpers.Runners(paths)
> ++        self.usr_lib_exec = os.path.join(os.path.dirname(__file__),
> ++                                         "../../../../../libexec")

where does that point to, the current-system libexec?
