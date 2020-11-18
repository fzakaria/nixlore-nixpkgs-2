From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS EC2 AMI: Support IMDSv2
Date: Wed, 18 Nov 2020 23:07:57 +0000
Message-ID: <104193.rc526483189@nixpkgs.nixlore.dev>
In-Reply-To: <104193.rc526472805@nixpkgs.nixlore.dev>
References: <104193@nixpkgs.nixlore.dev> <104193.rc526472805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104193#discussion_r526483189
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.nix b/nixos/modules/virtualisation/ec2-metadata-fetcher.nix
> @@ -1,23 +1,58 @@
> [...]
> +{ curl, targetRoot, wgetExtraOptions }:
> +# Note: be very cautious about dependencies, each dependency grows
> +# the closure of the initrd. Ideally we would not even require curl,
> +# but there is no reasonable way to send an HTTP PUT request without
> +# it. Note: do not be fooled: the wget referenced in this script
> +# is busybox's wget, not the fully featured one with --method support.
> +#
> +# Make sure that every package you depend on here is already listed as

I pushed the commit but github is behind:

```
[grahamc@Petunia:~/projects/github.com/NixOS/nixpkgs/nixos]$ git push grahamc ec2-metadata-imdsv2
Enumerating objects: 9, done.
Counting objects: 100% (9/9), done.
Delta compression using up to 8 threads
Compressing objects: 100% (5/5), done.
Writing objects: 100% (5/5), 1.12 KiB | 383.00 KiB/s, done.
Total 5 (delta 4), reused 0 (delta 0), pack-reused 0
remote: Resolving deltas: 100% (4/4), completed with 4 local objects.
To github.com:grahamc/nixpkgs.git
   b1c1087e937..e8551fdd14f  ec2-metadata-imdsv2 -> ec2-metadata-imdsv2


[grahamc@Petunia:~/projects/github.com/NixOS/nixpkgs/nixos]$ git diff b1c1087e937..e8551fdd14f
diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index d8b9a5f9b4b..1ef357463a1 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -49,6 +49,7 @@ in rec {
         [ "nixos.channel" ]
         (onFullSupported "nixos.dummy")
         (onAllSupported "nixos.iso_minimal")
+        (onAllSupported "nixos.amazonImage")
         (onSystems ["x86_64-linux"] "nixos.iso_plasma5")
         (onSystems ["x86_64-linux"] "nixos.iso_gnome")
         (onFullSupported "nixos.manual")
diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 6da2c59cedd..84bc71752c5 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -92,6 +92,7 @@ in rec {
       [ "nixos.channel"
         "nixos.dummy.x86_64-linux"
         "nixos.iso_minimal.x86_64-linux"
+        "nixos.amazonImage.x86_64-linux"
         "nixos.manual.x86_64-linux"
         "nixos.tests.boot.biosCdrom.x86_64-linux"
         "nixos.tests.containers-imperative.x86_64-linux"
```
