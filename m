From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: use meta.broken instead of throw when incompatible with kernel
Date: Thu, 21 Jan 2021 19:43:27 +0000
Message-ID: <109029.rc562150840@nixpkgs.nixlore.dev>
In-Reply-To: <109029.rc561966077@nixpkgs.nixlore.dev>
References: <109029@nixpkgs.nixlore.dev> <109029.rc561966077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109029#discussion_r562150840
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -174,6 +168,13 @@ let
>          license = licenses.cddl;
>          platforms = platforms.linux;
>          maintainers = with maintainers; [ hmenke jcumming jonringer wizeman fpletz globin mic92 ];
> +        broken = if
> +          buildKernel && (incompatibleKernelVersion != null) && versionAtLeast kernel.version incompatibleKernelVersion

```
[11:42:55] jon@jon-desktop /home/jon/projects/nixpkgs (release-20.09)
$ git pull
Already up to date.
[11:42:59] jon@jon-desktop /home/jon/projects/nixpkgs (release-20.09)
$ nix eval -f . linuxPackages.kernel.kernelAtLeast
<LAMBDA>
[11:43:17] jon@jon-desktop /home/jon/projects/nixpkgs (release-20.09)
$ git co master
Switched to branch 'master'
Your branch is behind 'origin/master' by 5 commits, and can be fast-forwarded.
  (use "git pull" to update your local branch)
[11:43:46] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix eval -f . linuxPackages.kernel.kernelAtLeast
<LAMBDA>
```
