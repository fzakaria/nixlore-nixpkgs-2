From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio: Module broken for existing users due to legacy `fs` backend no longer being supported
Date: Fri, 04 Nov 2022 13:39:43 +0000
Message-ID: <199318.c1303553180@nixpkgs.nixlore.dev>
In-Reply-To: <199318@nixpkgs.nixlore.dev>
References: <199318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199318#issuecomment-1303553180
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is not `--config-dir`, it's only deprecated but still there.

It seems there is a different issue, but it only affects users with existing data. That's why the test didn't catch it.

From the [documentation](https://min.io/docs/minio/linux/operations/install-deploy-manage/deploy-minio-single-node-single-drive.html#deploy-minio-single-node-single-drive)

> Important

> [RELEASE.2022-10-29T06-21-33Z](https://github.com/minio/minio/releases/tag/RELEASE.2022-10-29T06-21-33Z) fully removes the [deprecated Gateway/Filesystem](https://blog.min.io/deprecation-of-the-minio-gateway/) backends. MinIO returns an error if it starts up and detects existing Filesystem backend files.

> To migrate from an FS-backend deployment, use [mc mirror](https://min.io/docs/minio/linux/reference/minio-mc/mc-mirror.html#command-mc.mirror) or [mc cp](https://min.io/docs/minio/linux/reference/minio-mc/mc-cp.html#command-mc.cp) to copy your data over to a new MinIO SNSD deployment. You should also recreate any necessary users, groups, policies, and bucket configurations on the SNSD deployment.

It seems there is no easy way except for the user to manually do the migration.

Any ideas?
