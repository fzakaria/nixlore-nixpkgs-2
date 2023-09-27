From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.36.0 -> 1.37.1
Date: Wed, 27 Sep 2023 12:09:56 +0000
Message-ID: <257617.rc1338507152@nixpkgs.nixlore.dev>
In-Reply-To: <257617.rc1338490468@nixpkgs.nixlore.dev>
References: <257617@nixpkgs.nixlore.dev> <257617.rc1338490468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257617#discussion_r1338507152
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/update/librusty_v8.ts b/pkgs/development/web/deno/update/librusty_v8.ts
> @@ -74,7 +68,10 @@ export async function updateLibrustyV8(
>  ) {
>    log("Starting librusty_v8 update");
>    // 0.0.0
> -  const version = await getLibrustyV8Version(owner, repo, denoVersion);
> +  const cargoLockData = await getCargoLock(owner, repo, denoVersion);
> +  console.log(cargoLockData);
> +  const packageItem = cargoLockData.package.find(({ name }) => name === "v8");

Yes it would. Sorry I missed this @zvxzvxzv and thanks for the PR
