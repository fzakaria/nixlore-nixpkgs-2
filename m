From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.9.6 -> 0.10.0
Date: Tue, 13 Oct 2020 22:15:55 +0000
Message-ID: <100452.rc504289864@nixpkgs.nixlore.dev>
In-Reply-To: <100452.patch.5a0b1947edb1@nixpkgs.nixlore.dev>
References: <100452@nixpkgs.nixlore.dev> <100452.patch.5a0b1947edb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100452#discussion_r504289864
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/restic/default.nix b/pkgs/tools/backup/restic/default.nix
> @@ -1,19 +1,23 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "0lydll93n1lcn1fl669b9cikmzz9d6vfpc8ky3ng5fi8kj3v1dz7";
> +    sha256 = "0nrh52cjymzcf093sqqa3kfw2nimnx6qwn8aw0wsci2v2r84yzzx";
>    };
>  
> +  vendorSha256 = "1pfixq3mbfn12gyablc4g0j8r00md3887q0l8xgxy76z0d8w924s";
> +
> +  patches = [ ./remove-fuse-tests.diff ];

Just removing the file might be easier than a patch?

```
  postPatch = ''
    rm cmd/restic/integration_fuse_test.go
  '';
```
