From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hey-mail: init at 1.1.0
Date: Mon, 05 Apr 2021 20:42:14 +0000
Message-ID: <117878.rc607321178@nixpkgs.nixlore.dev>
In-Reply-To: <117878.rc607048119@nixpkgs.nixlore.dev>
References: <117878@nixpkgs.nixlore.dev> <117878.rc607048119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117878#discussion_r607321178
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/hey-mail/default.nix b/pkgs/applications/networking/mailreaders/hey-mail/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "hey-mail";
> +  version = "1.1.0";
> +
> +  src = fetchurl {

`zoom-us` has:

https://github.com/NixOS/nixpkgs/blob/560cc2af818e6f08c5ef316d2f1dedfa47aee51a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix#L119

And this enables anyone to update it with:

```
nix-shell maintainers/scripts/update.nix --argstr package zoom-us --argstr commit true
```

Which with a certain mediator calls the update script which has:

https://github.com/NixOS/nixpkgs/blob/560cc2af818e6f08c5ef316d2f1dedfa47aee51a/pkgs/applications/networking/instant-messengers/zoom-us/update.sh#L1-L10

-----

Overall, this is a sophisticated way of showing anyone interested not only where the version of the package appears in upstream's website, it also automates the process of retrieving the version string and updating the nix expression of the package. It doesn't build the package you updated but with `--argstr commit true` it runs a `git commit` with a proper `--message` suitable for the change in version done, if any. In your case it might be a bit more complicated because as I see it, you have to update 3-4 strings in the expression:

1. The version.
2. The `rev` maybe?
3. The hash that's part of the URL.
4. The `sha256` of the downloaded file.

`update-source-version` usually updates easily only `version` and `sha256` of the downloaded link. In your case it might get complicated. If you think it's above your Nix / shell skills level, at least please make the effort of explaining in a comment what is `rev` and where do you find the download link (I didn't find it easily) and what is the source of the small hash in the URL, if it's likely to change in the next version of the package.
