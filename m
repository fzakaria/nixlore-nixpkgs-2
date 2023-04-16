From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord-vencord: init at 4.1.1
Date: Sun, 16 Apr 2023 15:52:13 +0000
Message-ID: <226343.rc1167967749@nixpkgs.nixlore.dev>
In-Reply-To: <226343.rc1167957831@nixpkgs.nixlore.dev>
References: <226343@nixpkgs.nixlore.dev> <226343.rc1167957831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226343#discussion_r1167967749
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord.nix b/pkgs/applications/networking/instant-messengers/webcord/webcord-vencord/vencord.nix
> @@ -0,0 +1,23 @@
> +{
> +  runCommand,
> +  lib,
> +  curl,
> +  p7zip,
> +}:
> +# Fetchzip doesn't recognize the crx file as zip.

You can use the `extension` argument to `fetchzip`. Unfortunately, though, this fails: CRX extensions have a signature attached to them outside of the zip data. `unzip` succeeds, but returns 1 because it causes a warning, and thus `unpackFile` considers it to have failed.

Maybe this is an acceptable, if somewhat hacky, compromise. You can get unpackFile to pick the 7zip hook instead, and that should actually work:
```nix
fetchzip {
    url = "https://clients2.google.com/service/update2/crx?response=redirect&acceptformat=crx2,crx3&prodversion=109.0&x=id%3Dcbghhgpcnddeihccjmnadmkaejncjndb%26installsource%3Dondemand%26uc";
    extension = "7z";
    nativeBuildInputs = [ pkgs.p7zip ];
    stripRoot = false;
    hash = "sha256-JYpS9BD/O8PtXKW8OzAfmtiJeIIjY5E4SeBREWSUz9w=";
}
```

If that is an acceptable compromise though, the hack (using 7zip and .7z even though it's actually a zip archive) should be commented on most likely.
