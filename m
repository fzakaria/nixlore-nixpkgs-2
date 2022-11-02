From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unflac: init at 1.0
Date: Wed, 02 Nov 2022 17:09:08 +0000
Message-ID: <198572.rc1012070460@nixpkgs.nixlore.dev>
In-Reply-To: <198572.patch.971f2b006f0b@nixpkgs.nixlore.dev>
References: <198572@nixpkgs.nixlore.dev> <198572.patch.971f2b006f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198572#discussion_r1012070460
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/unflac/default.nix b/pkgs/tools/audio/unflac/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "unflac";
> +  version = "1.0";
> +
> +  src = fetchgit {
> +    url = "https://git.sr.ht/~ft/unflac";
> +    rev = "refs/tags/${version}";
> +    sha256 = "1vlwlm895mcvmxaxcid3vfji1zi9wjchz7divm096na4whj35cc4";
> +  };

Another nitpick, this could be:
```
 src = fetchFromSourcehut {
    owner = "~ft";
    repo = pname;
    rev = version;
  };
```
