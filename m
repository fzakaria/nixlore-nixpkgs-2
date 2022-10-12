From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: make it possible to use the existing backup cache for prune/check
Date: Wed, 12 Oct 2022 10:46:16 +0000
Message-ID: <188881.rc993297627@nixpkgs.nixlore.dev>
In-Reply-To: <188881.patch.dd34f474ed6c@nixpkgs.nixlore.dev>
References: <188881@nixpkgs.nixlore.dev> <188881.patch.dd34f474ed6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188881#discussion_r993297627
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
> @@ -98,6 +101,8 @@ import ./make-test-python.nix (
>            '${pkgs.restic}/bin/restic -r ${rcloneRepository} -p ${passwordFile} snapshots -c | grep -e "^1 snapshot"',
>            "systemctl start restic-backups-custompackage.service",
>            "grep 'backup .* /opt' /tmp/fake-restic.log",
> +          "cat /tmp/fake-restic.log",

Was this used for debugging? I don't think we need it in test.
