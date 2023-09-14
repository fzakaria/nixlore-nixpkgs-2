From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mastodon: generate and read yarn hash from dependencies dir
Date: Thu, 14 Sep 2023 09:28:40 +0000
Message-ID: <255009.rc1325667632@nixpkgs.nixlore.dev>
In-Reply-To: <255009.patch.14f76a96e8c2@nixpkgs.nixlore.dev>
References: <255009@nixpkgs.nixlore.dev> <255009.patch.14f76a96e8c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255009#discussion_r1325667632
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
> @@ -37,7 +37,9 @@ const downloadFileHttps = (fileName, url, expectedHash, hashType = 'sha1') => {
>  			res.on('end', () => {
>  				file.close()
>  				const h = hash.read()
> -				if (h != expectedHash) return reject(new Error(`hash mismatch, expected ${expectedHash}, got ${h}`))
> +				if (expectedHash === undefined){

At first glance this looks fine to include in this PR, but could you put it in a separate commit and explain the motivation in the message? This way the change could be easily reverted if it would end up causing trouble.
