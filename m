From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 02:04:49 +0000
Message-ID: <235024.rc1266096544@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1266055845@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1266055845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1266096544
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tclap-1.2/default.nix b/pkgs/development/libraries/tclap-1.2/default.nix

Yes. DCGM requires this version (see [here](https://github.com/NVIDIA/DCGM/blob/7e1012302679e4bb7496483b32dcffb56e528c92/dcgmbuild/scripts/0060_tclap.sh#L21)). tclap 1.4 is not backward compatible with 1.2 and it is also not officially released yet, but has existed as a long-running branch. Because of this, applications depend on one version or the other. We cannot merge them. However, I can refactor the files to look as you suggest.
