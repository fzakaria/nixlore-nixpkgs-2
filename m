From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.Nikola: fix
Date: Sun, 24 Jan 2021 01:11:41 +0000
Message-ID: <109940.rc563220700@nixpkgs.nixlore.dev>
In-Reply-To: <109940.patch.76054e38cd74@nixpkgs.nixlore.dev>
References: <109940@nixpkgs.nixlore.dev> <109940.patch.76054e38cd74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109940#discussion_r563220700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/piexif/default.nix b/pkgs/development/python-modules/piexif/default.nix
> @@ -1,18 +1,28 @@
> [...]
> +    rev = version;
> +    sha256 = "1akmaxq1cjr8wghwaaql1bd3sajl8psshl58lprgfsigrvnklp8b";
> +  };
> +
> +  patches = [
> +    # Fix tests with Pillow >= 7.2.0: https://github.com/hMatoba/Piexif/pull/109
> +    (fetchpatch {
> +      url = "${meta.homepage}/commit/5209b53e9689ce28dcd045f384633378d619718f.patch";

```suggestion
      url = "https://github.com/hMatoba/Piexif/commit/5209b53e9689ce28dcd045f384633378d619718f.patch";
```
