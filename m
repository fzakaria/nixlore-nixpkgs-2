From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Wed, 18 Oct 2023 20:36:34 +0000
Message-ID: <228099.rc1364507188@nixpkgs.nixlore.dev>
In-Reply-To: <228099.patch.b64e37642b92@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.patch.b64e37642b92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1364507188
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vharfbuzz/default.nix b/pkgs/development/python-modules/vharfbuzz/default.nix
> @@ -8,11 +8,11 @@
>  
>  buildPythonPackage rec {
>    pname = "vharfbuzz";
> -  version = "0.2.0";
> +  version = "0.1.4";

I assume this downgrade decision might need to be revisited now - maybe upstream improved the situation. If not, I'd squash this commit and it's parent into a single commit like this:

```
python3Packages.vharfbuzz0_1_4: init at 0.1.4
```

Then, put the information answering the question "why isn't the latest and greatest version of this project packaged?", that is available in the commit message, near the version string.
