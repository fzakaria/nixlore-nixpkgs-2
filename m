From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable oomd
Date: Mon, 03 Apr 2023 07:36:19 +0000
Message-ID: <169613.c1493826723@nixpkgs.nixlore.dev>
In-Reply-To: <169613@nixpkgs.nixlore.dev>
References: <169613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169613#issuecomment-1493826723
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [comment in this module](https://github.com/NixOS/nixpkgs/blob/e3652e0735fbec227f342712f180f4f21f0594f2/nixos/modules/system/boot/systemd/oomd.nix#L9-L10) says Fedora enables oomd on `-.slice` and `user@.service` by default, but this has changed [in F37](https://src.fedoraproject.org/rpms/systemd/c/7665e1796f915dedbf8e014f0a78f4f576d609bb) and again [on main 4 days ago](https://src.fedoraproject.org/rpms/systemd/c/1320fc300948e7c12d16ea8dd4e0fae3fd821d54).
It is now enabled [on `system.slice` and on all user slices](https://src.fedoraproject.org/rpms/systemd/blob/1320fc300948e7c12d16ea8dd4e0fae3fd821d54/f/systemd.spec#_773-774), both with the [same config](https://src.fedoraproject.org/rpms/systemd/blob/1320fc300948e7c12d16ea8dd4e0fae3fd821d54/f/10-oomd-per-slice-defaults.conf) as `user@.service` previously.
Should we update the NixOS module with options matching Fedoras's defaults?
