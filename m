From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 96: velero-1.5.1: 1 advisory [5.5]
Date: Thu, 05 Nov 2020 12:26:39 +0000
Message-ID: <102910.c722346639@nixpkgs.nixlore.dev>
In-Reply-To: <102910@nixpkgs.nixlore.dev>
References: <102910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102910#issuecomment-722346639
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [search](https://search.nix.gsc.io/?q=velero&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=velero+in%3Apath&type=Code)
> 
> * [ ]  [CVE-2020-3996](https://nvd.nist.gov/vuln/detail/CVE-2020-3996) CVSSv3=5.5 (nixos-unstable)
> 
> Scanned versions: nixos-unstable: [34ad166](https://github.com/NixOS/nixpkgs/commit/34ad166a830d3ac1541dcce571c52231f2f0865a).
> 
> Cc @bryanasdev000
> Cc @kalbasit
> Cc @mbode

Gonna look into that asap, but there is a high chance that #102128 already solved it.

Thanks for reporting.

EDIT: Yep, that PR already solves it, from: https://github.com/vmware-tanzu/velero/security/advisories/GHSA-72xg-3mcq-52v4

```
Patches
Users should upgrade their clusters to either v1.4.3 or v1.5.2 in order to fix the vulnerable behavior.

Both of these versions have been updated to associate bound PersistentVolumes with only their target PersistentVolumeClaims by leaving the claimRef intact on restore.
```
