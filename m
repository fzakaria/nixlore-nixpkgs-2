From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio: Module broken for existing users due to legacy `fs` backend no longer being supported
Date: Mon, 07 Nov 2022 19:45:29 +0000
Message-ID: <199318.c1306102717@nixpkgs.nixlore.dev>
In-Reply-To: <199318@nixpkgs.nixlore.dev>
References: <199318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199318#issuecomment-1306102717
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the only option is to manually migrate the data from the old instance to the new via `mc mirror`or `mc copy`.

One way to tackle this is to keep the current minio version around as `minio_legacy_fs`or similar. Then add an entry to the breaking change of the nixos with some basic migration instructions which would look something like follow:

1. Set `services.minio.package = pkgs.mino_legacy_fs;`
2. Do `mc mirror server/ ./local
3. Set `services.minio.package = pkgs.mino;`
4. Do `mc mirror ./local server/

This way people have the chance to migrate their data.

First I tought we should do this before 22.11 to avoid issues with new installations, but I don't think this is the case as minio seems to create the new backend already with the current version if non exists: https://min.io/docs/minio/linux/operations/install-deploy-manage/deploy-minio-single-node-single-drive.html#pre-existing-data
