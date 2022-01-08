From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4.src: fix sha256
Date: Sat, 08 Jan 2022 00:42:07 +0000
Message-ID: <153908.rc780601435@nixpkgs.nixlore.dev>
In-Reply-To: <153908.rc780589968@nixpkgs.nixlore.dev>
References: <153908@nixpkgs.nixlore.dev> <153908.rc780589968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153908#discussion_r780601435
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
> @@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
>    src = fetchurl {
>      # actually  https://cdist2.perforce.com/perforce/r21.2/bin.linux26x86_64/helix-core-server.tgz but upstream deletes releases
>      url = "https://web.archive.org/web/20211118024943/https://cdist2.perforce.com/perforce/r21.2/bin.linux26x86_64/helix-core-server.tgz";
> -    sha256 = "sha256-cmIMVek4lwVYJQbW8ziABftPZ0iIoAoSpR7cKuN4I7M=";

I don't understand why that would be needed.  A timestamped link on archive.org should be immutable.  Upstream shouldn't be able to break it.  I think maybe the hash was just wrong on the previous commit?
