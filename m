From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: 1.62.3 -> 1.66.0
Date: Wed, 06 Apr 2022 14:12:13 +0000
Message-ID: <167166.rc844001876@nixpkgs.nixlore.dev>
In-Reply-To: <167166.patch.aa010a329dd3@nixpkgs.nixlore.dev>
References: <167166@nixpkgs.nixlore.dev> <167166.patch.aa010a329dd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167166#discussion_r844001876
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openvscode-server/remove-node-download.patch b/pkgs/servers/openvscode-server/remove-node-download.patch
> @@ -1,27 +1,21 @@
> [...]
>   			...web
>   		);
>   
> -@@ -376,7 +373,6 @@
> - 			const destinationFolderName = `vscode-${type}${dashed(platform)}${dashed(arch)}`;
> - 
> - 			const serverTaskCI = task.define(`vscode-${type}${dashed(platform)}${dashed(arch)}${dashed(minified)}-ci`, task.series(
> --				gulp.task(`node-${platform}-${platform === 'darwin' ? 'x64' : arch}`),

I'm pretty sure this line needs to be added back in to the patchfile and updated to remove the equivalent line in the newer version of `./build/gulpfile.reh.js`. It looks like the build is failing when trying to download Node.js: https://github.com/NixOS/nixpkgs/pull/167166/checks?check_run_id=5839872793
